# Collect the runtime files, then build the portable ZIP and the setup in _build/dist.
param([Parameter(Mandatory=$true)][string]$Compiler)
$ErrorActionPreference='Stop'
$root=Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$version=(Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $root 'public-release.json') | ConvertFrom-Json).version
$ffmpeg=Join-Path $root 'vendor\ffmpeg.exe'
if((Get-FileHash -LiteralPath $ffmpeg -Algorithm SHA256).Hash -ne 'E98FE0E136C2894E12E3B2B81C43662E95AA274F347B9673B61500CA4AF4D06C'){throw 'Unexpected ffmpeg.exe'}
$build=Join-Path $root '_build'; $payload=Join-Path $build 'payload'; $dist=Join-Path $build 'dist'
foreach($folder in @($payload,$dist)){if(Test-Path -LiteralPath $folder){Remove-Item -Recurse -Force -LiteralPath $folder}; New-Item -ItemType Directory -Path $folder | Out-Null}
foreach($name in @('PeakMP3\PeakMP3.exe','PeakMP3\PeakMP3.exe.config','vendor\ffmpeg.exe','RIGHTS.md','THIRD_PARTY_NOTICES.md')){Copy-Item -LiteralPath (Join-Path $root $name) -Destination $payload}
$assets=Join-Path $payload 'ASSETS'
New-Item -ItemType Directory -Path (Join-Path $assets 'Vintage') | Out-Null
Copy-Item -LiteralPath (Join-Path $root 'PeakMP3\ASSETS\PeakMP3.ico') -Destination $assets
Copy-Item -Recurse -LiteralPath (Join-Path $root 'PeakMP3\ASSETS\Vintage\Runtime') -Destination (Join-Path $assets 'Vintage')
Copy-Item -Recurse -LiteralPath (Join-Path $root 'licenses') -Destination $payload
$portable=Join-Path $build ('PeakMP3-'+$version)
if(Test-Path -LiteralPath $portable){Remove-Item -Recurse -Force -LiteralPath $portable}
Copy-Item -Recurse -LiteralPath $payload -Destination $portable
Compress-Archive -LiteralPath $portable -DestinationPath (Join-Path $dist ('PeakMP3-'+$version+'-Portable.zip')) -CompressionLevel Optimal
& $Compiler /Qp ('/DAppVersion='+$version) (Join-Path $root 'installer\PeakMP3.iss')
if($LASTEXITCODE -ne 0){throw 'Installer compilation failed'}
Get-ChildItem -LiteralPath $dist | Get-FileHash -Algorithm SHA256 | Format-List
