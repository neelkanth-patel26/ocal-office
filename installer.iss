; ============================================================
;  Ocal Office - Inno Setup 6 Installer
;  Version  : 0.12.57
;  Builder  : Gaming Network Studio
;  Compiler : Inno Setup 6
; ============================================================

[Setup]
AppId={{9F3B2E71-6D4A-4C98-A813-4E7C1F8B5A20}
AppName=Ocal Office
AppVersion=0.12.57
AppVerName=Ocal Office 0.12.57
AppPublisher=Gaming Network Studio
AppPublisherURL=https://github.com/neelkanth-patel26/ocal-office
AppSupportURL=https://github.com/neelkanth-patel26/ocal-office/issues
AppUpdatesURL=https://github.com/neelkanth-patel26/ocal-office/releases
AppCopyright=Copyright (C) 2026 Gaming Network Studio
DefaultDirName={autopf}\Ocal Office
DefaultGroupName=Ocal Office
OutputDir=dist-inno
OutputBaseFilename=Ocal-Office-0.12.57-Setup
SetupIconFile=apps\shell\build\icon.ico
Compression=lzma2/ultra64
LZMAUseSeparateProcess=yes
SolidCompression=yes
DiskSpanning=no
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=commandline
ArchitecturesAllowed=x64compatible x64
ArchitecturesInstallIn64BitMode=x64compatible x64
LicenseFile=LICENSE
MinVersion=10.0.17763
UninstallDisplayIcon={app}\Ocal Office.exe
UninstallDisplayName=Ocal Office
VersionInfoVersion=0.12.57.0
VersionInfoCompany=Gaming Network Studio
VersionInfoDescription=Ocal Office Installer
VersionInfoProductName=Ocal Office
VersionInfoProductVersion=0.12.57
WizardStyle=modern
ShowLanguageDialog=no
CloseApplications=yes
RestartIfNeededByRun=no
UsedUserAreasWarning=no

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
Source: "apps\shell\release\win-unpacked\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\Ocal Office"; Filename: "{app}\Ocal Office.exe"
Name: "{autodesktop}\Ocal Office"; Filename: "{app}\Ocal Office.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\Ocal Office.exe"; Description: "{cm:LaunchProgram,Ocal Office}"; Flags: nowait postinstall skipifsilent
