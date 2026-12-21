param([Parameter(Mandatory)]$Sdk,[Parameter(Mandatory)]$Jdk,[Parameter(Mandatory)]$Out)
$ErrorActionPreference='Stop'
$env:JAVA_HOME=$Jdk
$tools="$Sdk/build-tools/36.0.0"
$platform="$Sdk/platforms/android-36/android.jar"
$keys=Join-Path $env:LOCALAPPDATA 'LumaMessenger-Signing'
if(!(Test-Path $keys)){
 New-Item -ItemType Directory $keys|Out-Null
 icacls.exe $keys /inheritance:r /grant:r "$([System.Security.Principal.WindowsIdentity]::GetCurrent().Name):(OI)(CI)F"|Out-Null
 if($LASTEXITCODE){throw 'ACL'}
 $password=([Convert]::ToBase64String([Security.Cryptography.RandomNumberGenerator]::GetBytes(36)))
 ConvertTo-SecureString $password -AsPlainText -Force|ConvertFrom-SecureString|Set-Content "$keys/local.dpapi"
}
$secret=Get-Content "$keys/local.dpapi" |ConvertTo-SecureString
$env:LUMA_STORE_PASS=([pscredential]::new("sign",$secret)).GetNetworkCredential().Password
$dir=Join-Path $env:TEMP ('SoveliqBuild-'+[guid]::NewGuid())
New-Item -ItemType Directory "$dir/classes" -Force|Out-Null
$Out=[IO.Path]::GetFullPath($Out)
Push-Location $dir
try{
if(!(Test-Path "$keys/luma.p12")){
 & "$Jdk/bin/keytool.exe" -genkeypair -keystore "$keys/luma.p12" -storetype PKCS12 -storepass:env LUMA_STORE_PASS -keypass:env LUMA_STORE_PASS -alias luma -keyalg RSA -keysize 3072 -validity 10000 -dname "CN=Soveliq Messenger"
 if($LASTEXITCODE){throw 'keytool'}
}
& "$tools/aapt2.exe" compile --dir "$PSScriptRoot/res" -o res.zip
if($LASTEXITCODE){throw 'resources'}
& "$tools/aapt2.exe" link -I $platform --manifest "$PSScriptRoot/AndroidManifest.xml" -o app.apk res.zip
if($LASTEXITCODE){throw 'manifest'}
& "$Jdk/bin/javac.exe" -encoding UTF-8 -source 8 -target 8 -bootclasspath "$platform;$tools/core-lambda-stubs.jar" -d classes "$PSScriptRoot/MainActivity.java"
if($LASTEXITCODE){throw 'java'}
& "$Jdk/bin/jar.exe" cf code.jar -C classes .
& "$tools/d8.bat" --min-api 26 --lib $platform --output . code.jar
if($LASTEXITCODE){throw 'dex'}
& "$tools/aapt.exe" add app.apk classes.dex
if($LASTEXITCODE){throw 'apk'}
& "$tools/zipalign.exe" -p 4 app.apk aligned.apk
if($LASTEXITCODE){throw 'zipalign'}
& "$tools/apksigner.bat" sign --ks "$keys/luma.p12" --ks-pass env:LUMA_STORE_PASS --v4-signing-enabled false --out $Out aligned.apk
if($LASTEXITCODE){throw 'sign'}
& "$tools/apksigner.bat" verify --verbose $Out
if($LASTEXITCODE){throw 'verification'}
}finally{Pop-Location;Remove-Item Env:LUMA_STORE_PASS}

