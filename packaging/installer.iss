#define MyAppName "UXPlay 投影接收器"
#define MyAppVersion "0.1.0"
#define MyAppPublisher "UXPlay 投影接收器"
#define MyAppExeName "UXPlayReceiver.exe"
#ifndef AppSource
#define AppSource "..\dist\app"
#endif
#ifndef InstallerOutputDir
#define InstallerOutputDir "..\dist\installer"
#endif

[Setup]
AppId={{3C3A89E5-8C05-4C56-A69A-9E8732DA2214}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
DefaultDirName={autopf}\UXPlay 投影接收器
DefaultGroupName={#MyAppName}
DisableProgramGroupPage=yes
OutputDir={#InstallerOutputDir}
OutputBaseFilename=UXPlayReceiverSetup
Compression=lzma
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=admin
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
#ifdef AppIcon
SetupIconFile={#AppIcon}
#endif

[Languages]
Name: "traditionalchinese"; MessagesFile: "Languages\ChineseTraditional.isl"

[Tasks]
Name: "desktopicon"; Description: "建立桌面捷徑"; GroupDescription: "額外捷徑："
Name: "autostart"; Description: "Windows 開機時自動啟動 UXPlay 投影接收器"; GroupDescription: "啟動設定："

[Files]
Source: "{#AppSource}\*"; DestDir: "{app}"; Excludes: "*.pdb"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "..\scripts\install-prereqs.ps1"; DestDir: "{app}\scripts"; Flags: ignoreversion
Source: "..\redist\*"; DestDir: "{app}\redist"; Flags: ignoreversion recursesubdirs createallsubdirs
#ifexist "C:\ProgramData\Apple\Installer Cache\Bonjour 3.1.0.1\Bonjour64.msi"
Source: "C:\ProgramData\Apple\Installer Cache\Bonjour 3.1.0.1\Bonjour64.msi"; DestDir: "{app}\redist"; Flags: ignoreversion
#endif
#ifexist "C:\ProgramData\Apple\Installer Cache\Bonjour 3.1.0.1\Bonjour.msi"
Source: "C:\ProgramData\Apple\Installer Cache\Bonjour 3.1.0.1\Bonjour.msi"; DestDir: "{app}\redist"; Flags: ignoreversion
#endif

[Icons]
Name: "{group}\UXPlay 投影接收器"; Filename: "{app}\{#MyAppExeName}"; IconFilename: "{app}\{#MyAppExeName}"
Name: "{autodesktop}\UXPlay 投影接收器"; Filename: "{app}\{#MyAppExeName}"; IconFilename: "{app}\{#MyAppExeName}"; Tasks: desktopicon
Name: "{commonstartup}\UXPlay 投影接收器"; Filename: "{app}\{#MyAppExeName}"; IconFilename: "{app}\{#MyAppExeName}"; Tasks: autostart

[Run]
Filename: "powershell.exe"; Parameters: "-NoProfile -ExecutionPolicy Bypass -File ""{app}\scripts\install-prereqs.ps1"""; Flags: runhidden
Filename: "{app}\{#MyAppExeName}"; Description: "啟動 UXPlay 投影接收器"; Flags: nowait postinstall skipifsilent

[UninstallRun]
Filename: "powershell.exe"; Parameters: "-NoProfile -ExecutionPolicy Bypass -Command ""Get-Process uxplay -ErrorAction SilentlyContinue | Stop-Process -Force; Get-NetFirewallRule -Group 'UXPlay 投影接收器' -ErrorAction SilentlyContinue | Remove-NetFirewallRule"""; Flags: runhidden; RunOnceId: "RemoveUXPlayFirewallRules"
