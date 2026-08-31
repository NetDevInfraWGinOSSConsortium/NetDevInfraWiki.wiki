# CRMAppPool

- [TOP](MS_FrontPage) > [Dynamics CRM](MS_DynamicsCRM) > [CRMの展開の管理とトラブルシューティング](MS_CRMDeploymentManagement)
  - CRMAppPool

## 概要

- [Dynamics CRM](MS_DynamicsCRM) の Web アプリケーション・サーバーである\
  [IIS](MS_IIS) のアプリケーションプール（`MS_ApplicationPool.md`）と呼ばれるプロセス。

- アカウント指定の件は、[こちら](MS_CRMDeploymentManagement)を参照。

> **補足（元ページが短いため、要点を補う）**: `CRMAppPool` は\
> [IIS](MS_IIS) 上で Dynamics CRM の Web アプリケーションを実行する\
> アプリケーションプール（`MS_ApplicationPool.md`）の名前である。\
> ここで指定した ID（実行アカウント）が、
>
> - [CRMのインストールと構成](MS_CRMInstallation)で作成される\
>   **`PrivUserGroup`**（特殊な管理特権）
> - **`SQLAccessGroup`**（組織データベースの `db_owner`）
>
> のメンバとして登録される。つまり、**`CRMAppPool` の ID が\
> CRM から DB への実質的なアクセス主体**になる。
>
> 実務上の注意点は次のとおり。
>
> - **アカウントを変更するときは、上記のグループへの登録も併せて行う**。\
>   IIS 側だけ変えると DB に接続できなくなる。\
>   Microsoft は手作業ではなく\
>   [展開マネージャ](MS_CRMDeploymentManager)や\
>   専用の手順を使うことを案内していた。
> - **[SPN](MS_SPN) の登録先も変わる**。\
>   [NLB](MS_NLB) 構成や Kerberos 認証を使う場合、\
>   アカウント変更に伴って [SPN](MS_SPN) の張り替えが必要になる\
>   （→ [CRMの高可用性オプション](MS_CRMHighAvailability)）。
> - **[ビルトイン システム アカウント](MS_BuiltInSystemAccounts) は推奨されない**。\
>   [CRMのインストールと構成](MS_CRMInstallation)のとおり、\
>   最小権限の[ドメイン アカウント](MS_DomainAccount)を使う。
>
> これらは「アプリケーション プールの ID を変えたら動かなくなった」という\
> 定番の障害の原因であり、\
> [CRMの展開の管理とトラブルシューティング](MS_CRMDeploymentManagement)で\
> 扱われている理由でもある。

## 参考

- 本 Wiki 内
  - [Dynamics CRM](MS_DynamicsCRM)
  - [CRMの展開の管理とトラブルシューティング](MS_CRMDeploymentManagement)
  - [CRMのインストールと構成](MS_CRMInstallation)
  - [IIS](MS_IIS)
  - アプリケーションプール（`MS_ApplicationPool.md`）

---

Tags: Dynamics CRM
