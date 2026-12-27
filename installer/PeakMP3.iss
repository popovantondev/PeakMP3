; Per-user setup for PeakMP3. The payload folder is prepared by tools/package.ps1.
[Setup]
AppId=popovantondev.PeakMP3
AppName=PeakMP3
AppVersion={#AppVersion}
AppVerName=PeakMP3 {#AppVersion} Preview
AppPublisher=popovantondev
AppPublisherURL=https://github.com/popovantondev/PeakMP3
AppSupportURL=https://github.com/popovantondev/PeakMP3/issues
DefaultDirName={localappdata}\Programs\PeakMP3
DisableDirPage=yes
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
MinVersion=6.1sp1
WizardStyle=modern
SetupIconFile=..\PeakMP3\ASSETS\PeakMP3.ico
UninstallDisplayIcon={app}\PeakMP3.exe
Compression=lzma2/max
SolidCompression=yes
OutputDir=..\_build\dist
OutputBaseFilename=PeakMP3-{#AppVersion}-Setup

[Languages]
Name: "en"; MessagesFile: "compiler:Default.isl"
Name: "ru"; MessagesFile: "compiler:Languages\Russian.isl"
Name: "de"; MessagesFile: "compiler:Languages\German.isl"

[CustomMessages]
en.MissingRuntime=PeakMP3 needs the system .NET Framework 3.5 or 4. Windows 7 SP1 normally includes .NET 3.5.1. Setup does not enable Windows features or request administrator rights.
ru.MissingRuntime=Для PeakMP3 нужен системный .NET Framework 3.5 или 4. Windows 7 SP1 обычно содержит .NET 3.5.1. Установщик не включает компоненты Windows и не запрашивает права администратора.
de.MissingRuntime=PeakMP3 benötigt das System-.NET Framework 3.5 oder 4. Windows 7 SP1 enthält normalerweise .NET 3.5.1. Das Setup aktiviert keine Windows-Features und verlangt keine Administratorrechte.

[Files]
Source: "..\_build\payload\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{userdesktop}\PeakMP3"; Filename: "{app}\PeakMP3.exe"
Name: "{userprograms}\PeakMP3"; Filename: "{app}\PeakMP3.exe"

[Run]
Filename: "{app}\PeakMP3.exe"; Parameters: "--language {language}"; Description: "{cm:LaunchProgram,PeakMP3}"; Flags: nowait postinstall skipifsilent

[Code]
function InitializeSetup(): Boolean;
var Installed: Cardinal;
begin
  Result := (RegQueryDWordValue(HKLM, 'SOFTWARE\Microsoft\NET Framework Setup\NDP\v3.5', 'Install', Installed) and (Installed = 1)) or
            (RegQueryDWordValue(HKLM, 'SOFTWARE\Microsoft\NET Framework Setup\NDP\v4\Full', 'Install', Installed) and (Installed = 1));
  if not Result then SuppressibleMsgBox(CustomMessage('MissingRuntime'), mbError, MB_OK, IDOK);
end;
