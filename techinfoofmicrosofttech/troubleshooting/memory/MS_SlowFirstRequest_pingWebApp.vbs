Set objIE = CreateObject("InternetExplorer.Application")
objIE.Visible = False
objIE.Navigate("http://www.google.com/")
WScript.Sleep(5000)
objIE.Quit() 