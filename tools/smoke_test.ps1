# Install the built setup silently, run the engine and window tests against it, open the program, uninstall it.
$ErrorActionPreference='Stop'
$root=Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$build=Join-Path $root '_build'; $smoke=Join-Path $build 'smoke'; New-Item -ItemType Directory -Force -Path $smoke | Out-Null
$version=(Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $root 'public-release.json') | ConvertFrom-Json).version
$setup=Join-Path $build ('dist\PeakMP3-'+$version+'-Setup.exe')
$p=Start-Process -FilePath $setup -ArgumentList '/VERYSILENT','/SUPPRESSMSGBOXES','/NORESTART' -PassThru -Wait
if($p.ExitCode -ne 0){throw ('Setup exit code '+$p.ExitCode)}
$app=Join-Path $env:LOCALAPPDATA 'Programs\PeakMP3'; $exe=Join-Path $app 'PeakMP3.exe'
if((Get-Item -LiteralPath $exe).VersionInfo.FileVersion -ne ($version+'.0')){throw 'Wrong file version'}
& (Join-Path $app 'ffmpeg.exe') -version | Select-Object -First 1
if($LASTEXITCODE -ne 0){throw 'ffmpeg does not start'}

# Test program: all sources except the entry point, plus the test file.
$refs=Join-Path $build 'references\Microsoft.NETFramework.ReferenceAssemblies.net35.1.0.3\build\.NETFramework\v3.5'
$csc=Join-Path $env:WINDIR 'Microsoft.NET\Framework\v4.0.30319\csc.exe'
$bench=Join-Path $build 'bench'; if(Test-Path -LiteralPath $bench){Remove-Item -Recurse -Force -LiteralPath $bench}
Copy-Item -Recurse -LiteralPath $app -Destination $bench
$sources=@(Get-ChildItem (Join-Path $root 'PeakMP3\SOURCE\*.cs') | Where-Object {$_.Name -ne 'Program.cs'} | ForEach-Object FullName)
$libraries=@('mscorlib.dll','System.dll','System.Core.dll','System.Drawing.dll','System.Windows.Forms.dll') | ForEach-Object {'/r:'+(Join-Path $refs $_)}
foreach($test in @('Qa','ExportBaseline')){
 & $csc /nologo /noconfig /nostdlib+ /langversion:3 /platform:x86 /codepage:65001 /target:exe ('/out:'+(Join-Path $bench ($test+'.exe'))) @libraries @sources (Join-Path $root ('PeakMP3\TESTS\'+$test+'.cs'))
 if($LASTEXITCODE -ne 0){throw ('Test compilation failed: '+$test)}
 Copy-Item -LiteralPath (Join-Path $app 'PeakMP3.exe.config') -Destination (Join-Path $bench ($test+'.exe.config'))
}
function Run($name,$arguments){& (Join-Path $bench $name) @arguments; if($LASTEXITCODE -ne 0){throw ($name+' failed: '+$arguments[0])}}
Run 'Qa.exe' @('unit')
$clip=(Get-ChildItem -Recurse (Join-Path $root 'music') -Filter 'density-0.mp3' | Select-Object -First 1).FullName
foreach($density in 0,7,10){Run 'ExportBaseline.exe' @($clip,[string]$density,(New-Item -ItemType Directory -Force -Path (Join-Path $smoke ('export-'+$density))).FullName,(Join-Path $app 'ffmpeg.exe'))}
if(@(Get-ChildItem -Recurse $smoke -Filter '*.mp3').Count -ne 3){throw 'Expected three exported MP3 files'}

# The real program: one window, a second start only brings the first one forward.
$first=Start-Process -FilePath $exe -ArgumentList '--language','en' -PassThru; Start-Sleep -Seconds 8; $first.Refresh()
if($first.HasExited -or $first.MainWindowTitle -notmatch 'PeakMP3'){throw ('PeakMP3 window did not open: '+$first.MainWindowTitle)}
Add-Type -AssemblyName System.Drawing,System.Windows.Forms
$area=[Windows.Forms.Screen]::PrimaryScreen.Bounds; $shot=New-Object Drawing.Bitmap $area.Width,$area.Height; $canvas=[Drawing.Graphics]::FromImage($shot)
$canvas.CopyFromScreen($area.Location,[Drawing.Point]::Empty,$area.Size); $shot.Save((Join-Path $smoke 'window.png')); $canvas.Dispose(); $shot.Dispose()
$second=Start-Process -FilePath $exe -PassThru; if(!$second.WaitForExit(15000)){throw 'Second start did not hand over to the open window'}
if($second.ExitCode -ne 0){throw 'Second start failed'}
Stop-Process -Id $first.Id; Start-Sleep -Seconds 2
$u=Start-Process -FilePath (Join-Path $app 'unins000.exe') -ArgumentList '/VERYSILENT','/SUPPRESSMSGBOXES' -PassThru -Wait; Start-Sleep -Seconds 3
if(Test-Path -LiteralPath $exe){throw 'Uninstall left the program'}
Write-Output 'Smoke test passed.'
