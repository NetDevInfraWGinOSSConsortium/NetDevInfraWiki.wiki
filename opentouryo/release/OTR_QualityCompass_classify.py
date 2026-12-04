# -*- coding: utf-8 -*-
"""認証系のバグの Issue の収束の見通しを計る（OTR_QualityCompass「収束の見通し」）。

使い方（参照系の git と gh だけを使う。git fetch は人が行う）:
    python -X utf8 OTR_QualityCompass_classify.py --otr C:/OpenTouryo --mpas C:/MultiPurposeAuthSite --end 2026-12-04

数え方:
    - bug のラベルの Issue と、修正のコミットに Found-By: のある Issue の和（--since 以降に作った Issue）
    - EXCL（テストの足場・CI・DDL・雛形・機能の追加）を除く。Open 棟梁はタイトルが AUTH に当たるものだけ
    - SAMPLE は Open 棟梁のサンプルの不具合（「lib」の集計から除く）
    - 見つけた日は Issue を作った日。週は月曜始まり
    - 減少の傾向はラプラス検定の U（< -2 で減少、> 2 で増加）
    - 指数形はゴエル・奥本のモデルの最尤推定（減少の傾向が無ければ「収束せず」）
新しい Issue が増えたら、EXCL・SAMPLE を見直す（判断はページの「数え方」に従う）。
"""
import argparse
import collections
import datetime
import json
import math
import re
import subprocess

OWNER = 'OpenTouryoProject'

AUTH = re.compile(
    r'JWT|JWS|JWE|Jwt|Jwk|JWK|OAuth|OIDC|SAML|Saml|IdToken|id_token|at_hash|aud|iss|nbf|exp|'
    r'Request ?Object|RequestObject|Assertion|assertion|client_|DPoP|PAR|FAPI|CIBA|ciba|JARM|PKCE|'
    r'redirect_uri|nonce|token|トークン|認可|認証|外部ログイン|IdP|SignedXml|署名|ES256|ES384|ES512|PS256|'
    r'Basic|Authorization|jwks|Discovery|userinfo|ROPC|end_session|Cookie|SameSite|WebAuthn|device|'
    r'動的登録|DCR|sector|max_age|prompt|auth_time|CORS|tls_client|mTLS|introspect|revocation|jti|scope|'
    r'response_type|response_mode|ID 連携|ログアウト|Logout|Hybrid|TestHybrid|セッション')

# 認証系でない・不具合でない Issue（2026-12-04 に判断）
EXCL = {
    'OpenTouryo': {509, 512, 515, 563, 608, 612, 616, 625, 626, 628, 629, 630, 631, 636, 637, 651,
                   701, 704, 706, 722, 723},
    'MultiPurposeAuthSite': {206, 269, 299, 329, 409, 434, 447, 292, 373, 385, 412, 440, 454, 457, 460},
}
# Open 棟梁のサンプル・ツールの不具合
SAMPLE = {691, 694, 708, 709, 710, 725, 737, 738, 740, 741}


def run(args, cwd=None):
    return subprocess.run(args, cwd=cwd, capture_output=True, text=True, encoding='utf-8', check=True).stdout


def load(repo, path, since):
    issues = json.loads(run(['gh', 'issue', 'list', '-R', f'{OWNER}/{repo}', '--state', 'all', '--limit', '1000',
                             '--search', f'created:>={since}', '--json', 'number,title,createdAt,labels']))
    al = {i['number']: i for i in issues}
    log = run(['git', 'log', '--no-merges', f'--since={since}',
               '--format=%s%x09%(trailers:key=Found-By,valueonly,separator=;)', 'origin/develop'], cwd=path)
    fb = {}
    for line in log.splitlines():
        s, _, f = line.partition('\t')
        m = re.search(r'#(\d+)', s)
        if m and f.strip():
            fb.setdefault(int(m.group(1)), f.split(';')[0].split()[0])
    ids = {n for n, i in al.items() if any(l['name'] == 'bug' for l in i['labels'])} | {n for n in fb if n in al}
    out = []
    for n in sorted(ids):
        if n in EXCL[repo]:
            continue
        i = al[n]
        if repo == 'OpenTouryo' and not AUTH.search(i['title']):
            continue
        out.append(dict(n=n, d=datetime.date.fromisoformat(i['createdAt'][:10]), fb=fb.get(n, '-'),
                        t=i['title'], sample=(repo == 'OpenTouryo' and n in SAMPLE)))
    return out


def laplace(ts, T):
    n = len(ts)
    return (sum(ts) / n - T / 2) / (T * math.sqrt(1 / (12 * n)))


def go_mle(ts, T):
    """ゴエル・奥本 m(t)=a(1-e^{-bt}) の最尤推定。減少の傾向が無ければ None。"""
    n, S = len(ts), sum(ts)

    def g(b):
        return n / b - S - n * T * math.exp(-b * T) / (1 - math.exp(-b * T))
    lo, hi = 1e-6, 5.0
    if g(lo) < 0:
        return None
    for _ in range(200):
        m = (lo + hi) / 2
        lo, hi = (m, hi) if g(m) > 0 else (lo, m)
    b = (lo + hi) / 2
    return n / (1 - math.exp(-b * T)), b


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--otr', required=True, help='OpenTouryo のクローン')
    ap.add_argument('--mpas', required=True, help='MultiPurposeAuthSite のクローン')
    ap.add_argument('--since', default='2026-07-01', help='Issue を作った日の下限')
    ap.add_argument('--end', default=datetime.date.today().isoformat(), help='集計の終わりの日')
    ap.add_argument('--starts', default='2026-09-07,2026-11-09,2026-11-16', help='モデルを当てはめる期間の始まり')
    ap.add_argument('--list', action='store_true', help='数えた Issue を一覧する')
    a = ap.parse_args()
    end = datetime.date.fromisoformat(a.end)
    starts = [datetime.date.fromisoformat(s) for s in a.starts.split(',')]

    for repo, path in [('OpenTouryo', a.otr), ('MultiPurposeAuthSite', a.mpas)]:
        o = [x for x in load(repo, path, a.since) if x['d'] <= end]
        print(f'== {repo}  {len(o)} 件（うちサンプル {sum(x["sample"] for x in o)}）')
        wk = collections.defaultdict(list)
        for x in o:
            wk[x['d'] - datetime.timedelta(days=x['d'].weekday())].append(x)
        for k in sorted(wk):
            v = wk[k]
            print(f'  {k}  {len(v):3d}（サンプル {sum(x["sample"] for x in v)}） {dict(collections.Counter(x["fb"] for x in v))}')
        for lab, flt in [('all', lambda x: True), ('lib', lambda x: not x['sample'])]:
            if repo != 'OpenTouryo' and lab == 'lib':
                continue
            for st in starts:
                ts = [(x['d'] - st).days + 0.5 for x in o if flt(x) and x['d'] >= st]
                T = (end - st).days + 1
                if not ts:
                    continue
                s = f'  [{lab}] {st}〜 n={len(ts)} 頻度={len(ts) / T * 7:.1f}/週 U={laplace(ts, T):+.2f}'
                r = go_mle(ts, T)
                if r:
                    aa, b = r
                    s += f' GO: 総数 {aa:.0f}・残り {aa - len(ts):.1f}・残り 1 件未満まで {max(0, math.log(aa) / b - T):.0f} 日'
                else:
                    s += ' GO: 収束せず（減少の傾向なし）'
                print(s)
        if a.list:
            for x in o:
                print(f'    #{x["n"]} {x["d"]} {x["fb"]:<18} {"S" if x["sample"] else " "} {x["t"][:60]}')


if __name__ == '__main__':
    main()
