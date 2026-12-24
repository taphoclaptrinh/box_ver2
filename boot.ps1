$ErrorActionPreference = "Stop"
$ProgressPreference = "SilentlyContinue"
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$dir = Join-Path $env:USERPROFILE "box"
New-Item -ItemType Directory -Path $dir -Force | Out-Null
Invoke-WebRequest -Uri "https://raw.githubusercontent.com/taphoclaptrinh/box_ver2/main/run.ps1" -OutFile (Join-Path $dir "run.ps1") -UseBasicParsing
Invoke-WebRequest -Uri "https://raw.githubusercontent.com/taphoclaptrinh/box_ver2/main/launcher.vbs" -OutFile (Join-Path $dir "launcher.vbs") -UseBasicParsing

$pw = $env:P
if (-not $pw -and -not $env:K -and -not $env:GEMINI_API_KEY) {
    $sec = Read-Host "Password" -AsSecureString
    $bstr = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($sec)
    try { $pw = [Runtime.InteropServices.Marshal]::PtrToStringAuto($bstr) }
    finally { [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($bstr) }
}

$vbs = Join-Path $dir "launcher.vbs"
if ($pw) {
    Start-Process wscript.exe -ArgumentList "`"$vbs`" `"$pw`""
} else {
    Start-Process wscript.exe -ArgumentList "`"$vbs`""
}
