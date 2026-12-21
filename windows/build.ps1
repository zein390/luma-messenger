param([Parameter(Mandatory)]$Sdk,[Parameter(Mandatory)]$Out)
$ErrorActionPreference='Stop'
New-Item -ItemType Directory -Force $Out|Out-Null
Copy-Item "$Sdk/lib/net462/Microsoft.Web.WebView2.Core.dll","$Sdk/lib/net462/Microsoft.Web.WebView2.WinForms.dll","$Sdk/build/native/x64/WebView2Loader.dll","$Sdk/LICENSE.txt","$Sdk/NOTICE.txt" -Destination $Out
& "$env:WINDIR/Microsoft.NET/Framework64/v4.0.30319/csc.exe" /nologo /target:winexe /platform:x64 /optimize+ /codepage:65001 "/win32icon:$PSScriptRoot\luma.ico" "/out:$Out\Soveliq.exe" "/r:$Out\Microsoft.Web.WebView2.Core.dll" "/r:$Out\Microsoft.Web.WebView2.WinForms.dll" "$PSScriptRoot\Soveliq.cs"
if($LASTEXITCODE){throw 'build failed'}

