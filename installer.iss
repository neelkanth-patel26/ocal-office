; ============================================================
;  Ocal Office - Inno Setup 6 Installer
;  Version  : 0.12.66
;  Builder  : Gaming Network Studio
;  Compiler : Inno Setup 6
; ============================================================

#define MyAppName "Ocal Office"
#ifndef MyAppVersion
  #define MyAppVersion "0.12.66"
#endif
#define MyAppPublisher "Gaming Network Studio"
#define MyAppURL "https://github.com/neelkanth-patel26/ocal-office"
#define MyAppExeName "Ocal Office.exe"

[Setup]
AppId={{9F3B2E71-6D4A-4C98-A813-4E7C1F8B5A20}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppVerName={#MyAppName} {#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppURL}
AppSupportURL={#MyAppURL}/issues
AppUpdatesURL={#MyAppURL}/releases
AppCopyright=Copyright (C) 2026 {#MyAppPublisher}
DefaultDirName={autopf}\Ocal Office
DefaultGroupName={#MyAppName}
OutputDir=dist-inno
OutputBaseFilename=Ocal-Office-{#MyAppVersion}-Setup
SetupIconFile=apps\shell\build\icon.ico
Compression=lzma2/normal
LZMAUseSeparateProcess=yes
SolidCompression=yes
DiskSpanning=no
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=commandline
ArchitecturesAllowed=x64compatible x64
ArchitecturesInstallIn64BitMode=x64compatible x64
LicenseFile=LICENSE
MinVersion=10.0.17763
UninstallDisplayIcon={app}\icon.ico
UninstallDisplayName={#MyAppName}
VersionInfoVersion={#MyAppVersion}.0
VersionInfoCompany={#MyAppPublisher}
VersionInfoDescription={#MyAppName} Installer
VersionInfoProductName={#MyAppName}
VersionInfoProductVersion={#MyAppVersion}
WizardStyle=modern
DisableWelcomePage=no
DisableFinishedPage=no
UsePreviousAppDir=yes
UsePreviousTasks=yes
UsePreviousSetupType=yes
RestartApplications=no
ShowLanguageDialog=no
CloseApplications=yes
RestartIfNeededByRun=no
UsedUserAreasWarning=no

; ── Detailed Catalog / Component Selection ──────────────────────────
[Types]
Name: "full";    Description: "Full Installation (Recommended - Complete Office Suite)"
Name: "compact"; Description: "Compact Installation (Core Office Runtime only)"
Name: "custom";  Description: "Custom Installation (Choose individual features)"; Flags: iscustom

[Components]
Name: "core";      Description: "Ocal Office Core Suite (Docs, Sheets, Slides & AI Workspace)"; Types: full compact custom; Flags: fixed
Name: "fileassoc"; Description: "Office Document File Associations (.docx, .xlsx, .pptx, .md, .csv)"; Types: full custom
Name: "pdfviewer"; Description: "Built-in PDF Viewer & Editor (File association for .pdf files)"; Types: full custom

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked
Name: "fileassoc";   Description: "Associate Office documents with Ocal Office"; GroupDescription: "File Associations"; Flags: unchecked

[CustomMessages]
InstallingCore=Installing Ocal Office core suite and components...
InstallingPDF=Registering native PDF document viewer...

LaunchAfterInstall=Launch Ocal Office now
ReleaseNotes=View release notes

; ── File Catalog ────────────────────────────────────────────
[InstallDelete]
Type: files; Name: "{app}\GenOffice.exe"

[Files]
; Load the welcome art before the large solid archive.
Source: "apps\shell\build\ollie.bmp"; Flags: dontcopy
Source: "apps\shell\build\ocal-inno.txt"; DestDir: "{app}\resources"; Flags: ignoreversion
; Core executable
Source: "apps\shell\release\win-unpacked\Ocal Office.exe"; DestDir: "{app}"; Flags: ignoreversion; Components: core
; All supporting Electron runtime files
Source: "apps\shell\release\win-unpacked\*"; DestDir: "{app}"; Excludes: "Ocal Office.exe"; Flags: ignoreversion recursesubdirs createallsubdirs; Components: core

; Icons & Graphics
Source: "apps\shell\build\icon.ico"; DestDir: "{app}"; Flags: ignoreversion; Components: core
Source: "apps\shell\build\docx.ico"; DestDir: "{app}"; Flags: ignoreversion; Components: fileassoc
Source: "apps\shell\build\xlsx.ico"; DestDir: "{app}"; Flags: ignoreversion; Components: fileassoc
Source: "apps\shell\build\pptx.ico"; DestDir: "{app}"; Flags: ignoreversion; Components: fileassoc
Source: "apps\shell\build\md.ico";   DestDir: "{app}"; Flags: ignoreversion; Components: fileassoc
Source: "apps\shell\build\txt.ico";  DestDir: "{app}"; Flags: ignoreversion; Components: fileassoc
Source: "apps\shell\build\json.ico"; DestDir: "{app}"; Flags: ignoreversion; Components: fileassoc
Source: "apps\shell\build\html.ico"; DestDir: "{app}"; Flags: ignoreversion; Components: fileassoc
Source: "apps\shell\build\pdf.ico";  DestDir: "{app}"; Flags: ignoreversion; Components: pdfviewer
Source: "apps\shell\build\installer_logo.bmp"; DestDir: "{app}"; Flags: ignoreversion uninsneveruninstall
Source: "LICENSE"; Flags: dontcopy

; ── Shortcuts ───────────────────────────────────────────────
[Icons]
Name: "{autoprograms}\Ocal Office";          Filename: "{app}\{#MyAppExeName}"; IconFilename: "{app}\icon.ico"; AppUserModelID: "com.ocal.office"
Name: "{group}\Uninstall Ocal Office";       Filename: "{uninstallexe}"
Name: "{autodesktop}\Ocal Office";           Filename: "{app}\{#MyAppExeName}"; Tasks: desktopicon; IconFilename: "{app}\icon.ico"; AppUserModelID: "com.ocal.office"

; ── Registry ────────────────────────────────────────────────
[Registry]
; Word / Docs File Associations
Root: HKA; Subkey: "Software\Classes\.docx";                                ValueType: string; ValueName: ""; ValueData: "OcalOffice.DOCX"; Flags: uninsdeletevalue; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\.doc";                                 ValueType: string; ValueName: ""; ValueData: "OcalOffice.DOCX"; Flags: uninsdeletevalue; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\.odt";                                 ValueType: string; ValueName: ""; ValueData: "OcalOffice.DOCX"; Flags: uninsdeletevalue; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\.hwpx";                                ValueType: string; ValueName: ""; ValueData: "OcalOffice.DOCX"; Flags: uninsdeletevalue; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\OcalOffice.DOCX";                      ValueType: string; ValueName: ""; ValueData: "Ocal Office Document"; Flags: uninsdeletekey; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\OcalOffice.DOCX";                      ValueType: string; ValueName: "FriendlyTypeName"; ValueData: "Ocal Office Document"; Flags: uninsdeletekey; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\OcalOffice.DOCX";                      ValueType: string; ValueName: "AppUserModelId"; ValueData: "com.ocal.office"; Flags: uninsdeletekey; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\OcalOffice.DOCX\DefaultIcon";          ValueType: string; ValueName: ""; ValueData: "{app}\docx.ico,0"; Flags: uninsdeletekey; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\OcalOffice.DOCX\shell\open";           ValueType: string; ValueName: "FriendlyAppName"; ValueData: "Ocal Office"; Flags: uninsdeletekey; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\OcalOffice.DOCX\shell\open\command";   ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" ""%1"""; Flags: uninsdeletekey; Components: fileassoc; Tasks: fileassoc

; Excel / Sheets File Associations
Root: HKA; Subkey: "Software\Classes\.xlsx";                                ValueType: string; ValueName: ""; ValueData: "OcalOffice.XLSX"; Flags: uninsdeletevalue; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\.xlsm";                                ValueType: string; ValueName: ""; ValueData: "OcalOffice.XLSX"; Flags: uninsdeletevalue; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\.xls";                                 ValueType: string; ValueName: ""; ValueData: "OcalOffice.XLSX"; Flags: uninsdeletevalue; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\.ods";                                 ValueType: string; ValueName: ""; ValueData: "OcalOffice.XLSX"; Flags: uninsdeletevalue; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\.csv";                                 ValueType: string; ValueName: ""; ValueData: "OcalOffice.XLSX"; Flags: uninsdeletevalue; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\OcalOffice.XLSX";                      ValueType: string; ValueName: ""; ValueData: "Ocal Office Spreadsheet"; Flags: uninsdeletekey; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\OcalOffice.XLSX";                      ValueType: string; ValueName: "FriendlyTypeName"; ValueData: "Ocal Office Spreadsheet"; Flags: uninsdeletekey; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\OcalOffice.XLSX";                      ValueType: string; ValueName: "AppUserModelId"; ValueData: "com.ocal.office"; Flags: uninsdeletekey; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\OcalOffice.XLSX\DefaultIcon";          ValueType: string; ValueName: ""; ValueData: "{app}\xlsx.ico,0"; Flags: uninsdeletekey; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\OcalOffice.XLSX\shell\open";           ValueType: string; ValueName: "FriendlyAppName"; ValueData: "Ocal Office"; Flags: uninsdeletekey; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\OcalOffice.XLSX\shell\open\command";   ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" ""%1"""; Flags: uninsdeletekey; Components: fileassoc; Tasks: fileassoc

; PowerPoint / Slides File Associations
Root: HKA; Subkey: "Software\Classes\.pptx";                                ValueType: string; ValueName: ""; ValueData: "OcalOffice.PPTX"; Flags: uninsdeletevalue; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\.ppt";                                 ValueType: string; ValueName: ""; ValueData: "OcalOffice.PPTX"; Flags: uninsdeletevalue; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\.odp";                                 ValueType: string; ValueName: ""; ValueData: "OcalOffice.PPTX"; Flags: uninsdeletevalue; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\OcalOffice.PPTX";                      ValueType: string; ValueName: ""; ValueData: "Ocal Office Presentation"; Flags: uninsdeletekey; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\OcalOffice.PPTX";                      ValueType: string; ValueName: "FriendlyTypeName"; ValueData: "Ocal Office Presentation"; Flags: uninsdeletekey; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\OcalOffice.PPTX";                      ValueType: string; ValueName: "AppUserModelId"; ValueData: "com.ocal.office"; Flags: uninsdeletekey; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\OcalOffice.PPTX\DefaultIcon";          ValueType: string; ValueName: ""; ValueData: "{app}\pptx.ico,0"; Flags: uninsdeletekey; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\OcalOffice.PPTX\shell\open";           ValueType: string; ValueName: "FriendlyAppName"; ValueData: "Ocal Office"; Flags: uninsdeletekey; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\OcalOffice.PPTX\shell\open\command";   ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" ""%1"""; Flags: uninsdeletekey; Components: fileassoc; Tasks: fileassoc

; Markdown File Associations
Root: HKA; Subkey: "Software\Classes\.md";                                  ValueType: string; ValueName: ""; ValueData: "OcalOffice.MD"; Flags: uninsdeletevalue; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\.markdown";                            ValueType: string; ValueName: ""; ValueData: "OcalOffice.MD"; Flags: uninsdeletevalue; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\OcalOffice.MD";                        ValueType: string; ValueName: ""; ValueData: "Ocal Markdown Document"; Flags: uninsdeletekey; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\OcalOffice.MD\DefaultIcon";            ValueType: string; ValueName: ""; ValueData: "{app}\md.ico,0"; Flags: uninsdeletekey; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\OcalOffice.MD\shell\open";             ValueType: string; ValueName: "FriendlyAppName"; ValueData: "Ocal Office"; Flags: uninsdeletekey; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\OcalOffice.MD\shell\open\command";     ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" ""%1"""; Flags: uninsdeletekey; Components: fileassoc; Tasks: fileassoc

; Text / Log File Association (Windows Notepad replacement)
Root: HKA; Subkey: "Software\Classes\.txt";                                 ValueType: string; ValueName: ""; ValueData: "OcalOffice.TXT"; Flags: uninsdeletevalue; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\.log";                                 ValueType: string; ValueName: ""; ValueData: "OcalOffice.TXT"; Flags: uninsdeletevalue; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\OcalOffice.TXT";                       ValueType: string; ValueName: ""; ValueData: "Ocal Text Document"; Flags: uninsdeletekey; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\OcalOffice.TXT";                       ValueType: string; ValueName: "FriendlyTypeName"; ValueData: "Ocal Text Document"; Flags: uninsdeletekey; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\OcalOffice.TXT";                       ValueType: string; ValueName: "AppUserModelId"; ValueData: "com.ocal.office"; Flags: uninsdeletekey; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\OcalOffice.TXT\DefaultIcon";           ValueType: string; ValueName: ""; ValueData: "{app}\txt.ico,0"; Flags: uninsdeletekey; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\OcalOffice.TXT\shell\open";            ValueType: string; ValueName: "FriendlyAppName"; ValueData: "Ocal Office"; Flags: uninsdeletekey; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\OcalOffice.TXT\shell\open\command";    ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" ""%1"""; Flags: uninsdeletekey; Components: fileassoc; Tasks: fileassoc

; JSON File Association
Root: HKA; Subkey: "Software\Classes\.json";                                ValueType: string; ValueName: ""; ValueData: "OcalOffice.JSON"; Flags: uninsdeletevalue; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\OcalOffice.JSON";                      ValueType: string; ValueName: ""; ValueData: "Ocal JSON Document"; Flags: uninsdeletekey; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\OcalOffice.JSON\DefaultIcon";          ValueType: string; ValueName: ""; ValueData: "{app}\json.ico,0"; Flags: uninsdeletekey; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\OcalOffice.JSON\shell\open";           ValueType: string; ValueName: "FriendlyAppName"; ValueData: "Ocal Office"; Flags: uninsdeletekey; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\OcalOffice.JSON\shell\open\command";   ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" ""%1"""; Flags: uninsdeletekey; Components: fileassoc; Tasks: fileassoc

; HTML File Association
Root: HKA; Subkey: "Software\Classes\.html";                                ValueType: string; ValueName: ""; ValueData: "OcalOffice.HTML"; Flags: uninsdeletevalue; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\.htm";                                 ValueType: string; ValueName: ""; ValueData: "OcalOffice.HTML"; Flags: uninsdeletevalue; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\OcalOffice.HTML";                      ValueType: string; ValueName: ""; ValueData: "Ocal HTML Document"; Flags: uninsdeletekey; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\OcalOffice.HTML\DefaultIcon";          ValueType: string; ValueName: ""; ValueData: "{app}\html.ico,0"; Flags: uninsdeletekey; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\OcalOffice.HTML\shell\open";           ValueType: string; ValueName: "FriendlyAppName"; ValueData: "Ocal Office"; Flags: uninsdeletekey; Components: fileassoc; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\OcalOffice.HTML\shell\open\command";   ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" ""%1"""; Flags: uninsdeletekey; Components: fileassoc; Tasks: fileassoc

; PDF File Association
Root: HKA; Subkey: "Software\Classes\.pdf";                                 ValueType: string; ValueName: ""; ValueData: "OcalOffice.PDF"; Flags: uninsdeletevalue; Components: pdfviewer; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\OcalOffice.PDF";                       ValueType: string; ValueName: ""; ValueData: "Ocal PDF Document"; Flags: uninsdeletekey; Components: pdfviewer; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\OcalOffice.PDF";                       ValueType: string; ValueName: "FriendlyTypeName"; ValueData: "Ocal PDF Document"; Flags: uninsdeletekey; Components: pdfviewer; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\OcalOffice.PDF";                       ValueType: string; ValueName: "FriendlyAppName"; ValueData: "Ocal Office"; Flags: uninsdeletekey; Components: pdfviewer; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\OcalOffice.PDF";                       ValueType: string; ValueName: "AppUserModelId"; ValueData: "com.ocal.office"; Flags: uninsdeletekey; Components: pdfviewer; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\OcalOffice.PDF\DefaultIcon";           ValueType: string; ValueName: ""; ValueData: "{app}\pdf.ico,0"; Flags: uninsdeletekey; Components: pdfviewer; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\OcalOffice.PDF\shell\open";            ValueType: string; ValueName: "FriendlyAppName"; ValueData: "Ocal Office"; Flags: uninsdeletekey; Components: pdfviewer; Tasks: fileassoc
Root: HKA; Subkey: "Software\Classes\OcalOffice.PDF\shell\open\command";    ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" ""%1"""; Flags: uninsdeletekey; Components: pdfviewer; Tasks: fileassoc

; Applications registration
Root: HKA; Subkey: "Software\Classes\Applications\Ocal Office.exe";                         ValueType: string; ValueName: "";                   ValueData: "Ocal Office";             Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\Applications\Ocal Office.exe";                         ValueType: string; ValueName: "FriendlyAppName";    ValueData: "Ocal Office";             Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\Applications\Ocal Office.exe";                         ValueType: string; ValueName: "ApplicationCompany"; ValueData: "{#MyAppPublisher}";       Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\Applications\Ocal Office.exe\DefaultIcon";             ValueType: string; ValueName: "";                   ValueData: "{app}\icon.ico,0";        Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\Applications\Ocal Office.exe\SupportedTypes";          ValueType: string; ValueName: ".docx";              ValueData: "";                        Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\Applications\Ocal Office.exe\SupportedTypes";          ValueType: string; ValueName: ".doc";               ValueData: "";                        Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\Applications\Ocal Office.exe\SupportedTypes";          ValueType: string; ValueName: ".odt";               ValueData: "";                        Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\Applications\Ocal Office.exe\SupportedTypes";          ValueType: string; ValueName: ".hwpx";              ValueData: "";                        Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\Applications\Ocal Office.exe\SupportedTypes";          ValueType: string; ValueName: ".xlsx";              ValueData: "";                        Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\Applications\Ocal Office.exe\SupportedTypes";          ValueType: string; ValueName: ".xlsm";              ValueData: "";                        Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\Applications\Ocal Office.exe\SupportedTypes";          ValueType: string; ValueName: ".xls";               ValueData: "";                        Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\Applications\Ocal Office.exe\SupportedTypes";          ValueType: string; ValueName: ".ods";               ValueData: "";                        Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\Applications\Ocal Office.exe\SupportedTypes";          ValueType: string; ValueName: ".csv";               ValueData: "";                        Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\Applications\Ocal Office.exe\SupportedTypes";          ValueType: string; ValueName: ".pptx";              ValueData: "";                        Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\Applications\Ocal Office.exe\SupportedTypes";          ValueType: string; ValueName: ".ppt";               ValueData: "";                        Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\Applications\Ocal Office.exe\SupportedTypes";          ValueType: string; ValueName: ".odp";               ValueData: "";                        Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\Applications\Ocal Office.exe\SupportedTypes";          ValueType: string; ValueName: ".pdf";               ValueData: "";                        Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\Applications\Ocal Office.exe\SupportedTypes";          ValueType: string; ValueName: ".md";                ValueData: "";                        Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\Applications\Ocal Office.exe\SupportedTypes";          ValueType: string; ValueName: ".markdown";          ValueData: "";                        Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\Applications\Ocal Office.exe\SupportedTypes";          ValueType: string; ValueName: ".txt";               ValueData: "";                        Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\Applications\Ocal Office.exe\SupportedTypes";          ValueType: string; ValueName: ".log";               ValueData: "";                        Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\Applications\Ocal Office.exe\SupportedTypes";          ValueType: string; ValueName: ".json";              ValueData: "";                        Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\Applications\Ocal Office.exe\SupportedTypes";          ValueType: string; ValueName: ".html";              ValueData: "";                        Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\Applications\Ocal Office.exe\SupportedTypes";          ValueType: string; ValueName: ".htm";               ValueData: "";                        Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\Applications\Ocal Office.exe\shell\open";              ValueType: string; ValueName: "FriendlyAppName";    ValueData: "Ocal Office";             Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\Applications\Ocal Office.exe\shell\open\command";      ValueType: string; ValueName: "";                   ValueData: """{app}\{#MyAppExeName}"" ""%1"""; Flags: uninsdeletekey

; Windows Default Apps Capabilities registration
Root: HKA; Subkey: "Software\OcalOffice\Capabilities";                                    ValueType: string; ValueName: "ApplicationName";        ValueData: "Ocal Office"; Flags: uninsdeletekey
Root: HKA; Subkey: "Software\OcalOffice\Capabilities";                                    ValueType: string; ValueName: "ApplicationIcon";        ValueData: "{app}\icon.ico,0"; Flags: uninsdeletekey
Root: HKA; Subkey: "Software\OcalOffice\Capabilities";                                    ValueType: string; ValueName: "ApplicationDescription"; ValueData: "Modern AI-native Office suite for documents, spreadsheets, presentations, PDFs, and Markdown"; Flags: uninsdeletekey
Root: HKA; Subkey: "Software\OcalOffice\Capabilities\FileAssociations";                   ValueType: string; ValueName: ".docx";      ValueData: "OcalOffice.DOCX"; Flags: uninsdeletekey
Root: HKA; Subkey: "Software\OcalOffice\Capabilities\FileAssociations";                   ValueType: string; ValueName: ".doc";       ValueData: "OcalOffice.DOCX"; Flags: uninsdeletekey
Root: HKA; Subkey: "Software\OcalOffice\Capabilities\FileAssociations";                   ValueType: string; ValueName: ".odt";       ValueData: "OcalOffice.DOCX"; Flags: uninsdeletekey
Root: HKA; Subkey: "Software\OcalOffice\Capabilities\FileAssociations";                   ValueType: string; ValueName: ".hwpx";      ValueData: "OcalOffice.DOCX"; Flags: uninsdeletekey
Root: HKA; Subkey: "Software\OcalOffice\Capabilities\FileAssociations";                   ValueType: string; ValueName: ".xlsx";      ValueData: "OcalOffice.XLSX"; Flags: uninsdeletekey
Root: HKA; Subkey: "Software\OcalOffice\Capabilities\FileAssociations";                   ValueType: string; ValueName: ".xlsm";      ValueData: "OcalOffice.XLSX"; Flags: uninsdeletekey
Root: HKA; Subkey: "Software\OcalOffice\Capabilities\FileAssociations";                   ValueType: string; ValueName: ".xls";       ValueData: "OcalOffice.XLSX"; Flags: uninsdeletekey
Root: HKA; Subkey: "Software\OcalOffice\Capabilities\FileAssociations";                   ValueType: string; ValueName: ".ods";       ValueData: "OcalOffice.XLSX"; Flags: uninsdeletekey
Root: HKA; Subkey: "Software\OcalOffice\Capabilities\FileAssociations";                   ValueType: string; ValueName: ".csv";       ValueData: "OcalOffice.XLSX"; Flags: uninsdeletekey
Root: HKA; Subkey: "Software\OcalOffice\Capabilities\FileAssociations";                   ValueType: string; ValueName: ".pptx";      ValueData: "OcalOffice.PPTX"; Flags: uninsdeletekey
Root: HKA; Subkey: "Software\OcalOffice\Capabilities\FileAssociations";                   ValueType: string; ValueName: ".ppt";       ValueData: "OcalOffice.PPTX"; Flags: uninsdeletekey
Root: HKA; Subkey: "Software\OcalOffice\Capabilities\FileAssociations";                   ValueType: string; ValueName: ".odp";       ValueData: "OcalOffice.PPTX"; Flags: uninsdeletekey
Root: HKA; Subkey: "Software\OcalOffice\Capabilities\FileAssociations";                   ValueType: string; ValueName: ".md";        ValueData: "OcalOffice.MD";   Flags: uninsdeletekey
Root: HKA; Subkey: "Software\OcalOffice\Capabilities\FileAssociations";                   ValueType: string; ValueName: ".markdown";  ValueData: "OcalOffice.MD";   Flags: uninsdeletekey
Root: HKA; Subkey: "Software\OcalOffice\Capabilities\FileAssociations";                   ValueType: string; ValueName: ".txt";       ValueData: "OcalOffice.TXT";  Flags: uninsdeletekey
Root: HKA; Subkey: "Software\OcalOffice\Capabilities\FileAssociations";                   ValueType: string; ValueName: ".log";       ValueData: "OcalOffice.TXT";  Flags: uninsdeletekey
Root: HKA; Subkey: "Software\OcalOffice\Capabilities\FileAssociations";                   ValueType: string; ValueName: ".json";      ValueData: "OcalOffice.JSON"; Flags: uninsdeletekey
Root: HKA; Subkey: "Software\OcalOffice\Capabilities\FileAssociations";                   ValueType: string; ValueName: ".html";      ValueData: "OcalOffice.HTML"; Flags: uninsdeletekey
Root: HKA; Subkey: "Software\OcalOffice\Capabilities\FileAssociations";                   ValueType: string; ValueName: ".htm";       ValueData: "OcalOffice.HTML"; Flags: uninsdeletekey
Root: HKA; Subkey: "Software\OcalOffice\Capabilities\FileAssociations";                   ValueType: string; ValueName: ".pdf";       ValueData: "OcalOffice.PDF";  Flags: uninsdeletekey
Root: HKA; Subkey: "Software\RegisteredApplications";                                     ValueType: string; ValueName: "Ocal Office"; ValueData: "Software\OcalOffice\Capabilities"; Flags: uninsdeletevalue

; AppUserModelId registration
Root: HKA; Subkey: "Software\Classes\AppUserModelId\com.ocal.office";                       ValueType: string; ValueName: "DisplayName";        ValueData: "Ocal Office";             Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\AppUserModelId\com.ocal.office";                       ValueType: string; ValueName: "IconUri";            ValueData: "{app}\icon.ico";          Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\AppUserModelId\com.ocal.office";                       ValueType: dword;  ValueName: "ShowInSettings";     ValueData: "1";                       Flags: uninsdeletekey

; App registration for Add/Remove Programs detail
Root: HKA; Subkey: "Software\OcalOffice"; ValueType: string; ValueName: "Version";     ValueData: "{#MyAppVersion}"; Flags: uninsdeletekey
Root: HKA; Subkey: "Software\OcalOffice"; ValueType: string; ValueName: "InstallPath"; ValueData: "{app}";          Flags: uninsdeletekey

; ── Post-Install Run ────────────────────────────────────────
[Run]
Filename: "{app}\{#MyAppExeName}"; Flags: nowait skipifnotsilent; Check: RelaunchAfterUpdate
Filename: "{app}\{#MyAppExeName}"; Description: "{cm:LaunchAfterInstall}"; Flags: nowait postinstall skipifsilent
Filename: "{#MyAppURL}/releases/tag/v{#MyAppVersion}"; Description: "{cm:ReleaseNotes}"; Flags: shellexec postinstall skipifsilent unchecked

; ── Complete Cleanup on Uninstall ───────────────────────────
[UninstallDelete]
Type: filesandordirs; Name: "{userappdata}\Ocal Office"
Type: filesandordirs; Name: "{localappdata}\Ocal Office"
Type: files;          Name: "{autodesktop}\Ocal Office.lnk"
Type: files;          Name: "{autoprograms}\Ocal Office.lnk"
Type: dirifempty; Name: "{app}"

[Code]
function DwmSetWindowAttribute(hWnd: HWND; dwAttribute: DWORD; var pvAttribute: DWORD; cbAttribute: DWORD): HRESULT; external 'DwmSetWindowAttribute@dwmapi.dll stdcall delayload';

procedure SHChangeNotify(wEventId: LongInt; uFlags: Cardinal; dwItem1: Cardinal; dwItem2: Cardinal);
external 'SHChangeNotify@shell32.dll stdcall';

const
  SHCNE_ASSOCCHANGED = $08000000;
  SHCNF_FLUSH        = $1000;

  DWMWA_WINDOW_CORNER_PREFERENCE = 33;
  DWMWCP_ROUND                   = 2;
  DWMWA_CAPTION_COLOR            = 35;
  DWMWA_TEXT_COLOR               = 36;

  COLOR_TEXT    = $2A170F; // #0F172A (Deep slate typography)
  COLOR_MUTED   = $8B7464; // #64748B (Slate muted)
  COLOR_HINT    = $B8A394; // #94A3B8 (Light slate hint)
  COLOR_ACCENT  = $DC5921; // #2159DC (Ocal Office Blue)
  COLOR_BOX_BG  = $FCFAF8; // #F8FAFC (Soft modern panel surface)
  COLOR_HEADER  = $695547; // #475569 (Label text)

var
  PnlMain: TPanel;
  PnlWelcome: TPanel;
  PnlOptionsBorder: TPanel;
  PnlOptions: TPanel;
  PnlInstalling: TPanel;
  PnlFinished: TPanel;
  PnlTerms: TPanel;

  Updating: Boolean;
  ImgLogo: TBitmapImage;
  LblBrandTitle: TLabel;
  LblBrandSub: TLabel;
  LblVersion: TLabel;
  BtnInstall: TNewButton;
  LblLegal: TLabel;
  LblLegal2: TLabel;
  BtnToggleOptions: TLabel;

  LblTermsTitle: TLabel;
  LblTermsSub: TLabel;
  BtnTabHighlights: TNewButton;
  BtnTabPrivacy: TNewButton;
  BtnTabFullEula: TNewButton;
  PnlViewHighlights: TPanel;
  PnlViewPrivacy: TPanel;
  PnlViewFullEula: TPanel;
  PnlTermsBorder: TPanel;
  PnlTermsInner: TPanel;
  ChkAcceptTerms: TNewCheckBox;
  BtnBackFromTerms: TNewButton;
  BtnAcceptFromTerms: TNewButton;
  BtnOpenLicenseExternal: TLabel;
  BtnViewTermsTopLink: TLabel;

  LblPathTitle: TLabel;
  EditPath: TNewEdit;
  BtnBrowse: TNewButton;
  Sep1: TBevel;
  ChkFileAssoc: TNewCheckBox;
  LblFileAssocSub: TLabel;
  ChkDesktopIcon: TNewCheckBox;
  LblDesktopSub: TLabel;
  ChkPDFViewer: TNewCheckBox;
  LblPDFSub: TLabel;
  ChkAllUsers: TNewCheckBox;
  LblAllUsersSub: TLabel;

  ImgInstallLogo: TBitmapImage;
  LblInstallTitle: TLabel;
  LblInstallStatus: TLabel;
  LblProgressPct: TLabel;
  PnlProgressTrack: TPanel;
  PnlProgressFill: TPanel;

  ImgFinishLogo: TBitmapImage;
  LblFinishedTitle: TLabel;
  LblFinishedSub: TLabel;
  BtnFinishLaunch: TNewButton;

  OptionsVisible: Boolean;

procedure ApplyModernTitleBar(FormHandle: HWND);
var
  CaptionColor, TextColor, CornerPref: DWORD;
begin
  CaptionColor := $00FFFFFF; // Seamless pure white titlebar
  DwmSetWindowAttribute(FormHandle, DWMWA_CAPTION_COLOR, CaptionColor, 4);

  TextColor := $002A170F; // Dark charcoal text
  DwmSetWindowAttribute(FormHandle, DWMWA_TEXT_COLOR, TextColor, 4);

  CornerPref := DWMWCP_ROUND;
  DwmSetWindowAttribute(FormHandle, DWMWA_WINDOW_CORNER_PREFERENCE, CornerPref, 4);
end;

procedure ChkAllUsersClick(Sender: TObject);
begin
  if ChkAllUsers.Checked then
    EditPath.Text := ExpandConstant('{commonpf}\Ocal Office')
  else
    EditPath.Text := WizardForm.DirEdit.Text;
end;

procedure BtnToggleOptionsClick(Sender: TObject);
begin
  OptionsVisible := not OptionsVisible;
  PnlOptionsBorder.Visible := OptionsVisible;
  if OptionsVisible then
  begin
    BtnToggleOptions.Caption := 'Hide options ▴';
    WizardForm.ClientHeight := ScaleY(464);
    PnlMain.Height := WizardForm.ClientHeight;
    PnlWelcome.Height := WizardForm.ClientHeight;
  end
  else
  begin
    BtnToggleOptions.Caption := 'Installation options ▾';
    WizardForm.ClientHeight := ScaleY(256);
    PnlMain.Height := WizardForm.ClientHeight;
    PnlWelcome.Height := WizardForm.ClientHeight;
  end;
end;

procedure BtnBrowseClick(Sender: TObject);
var
  NewDir: string;
begin
  NewDir := EditPath.Text;
  if BrowseForFolder('Select Installation Folder', NewDir, True) then
  begin
    EditPath.Text := NewDir;
  end;
end;

procedure SetTermsTabState(TabIdx: Integer);
begin
  if TabIdx = 0 then
  begin
    BtnTabHighlights.Caption := '✓  Key Highlights';
    BtnTabHighlights.Font.Style := [fsBold];
  end
  else
  begin
    BtnTabHighlights.Caption := 'Key Highlights';
    BtnTabHighlights.Font.Style := [];
  end;

  if TabIdx = 1 then
  begin
    BtnTabPrivacy.Caption := '✓  Privacy & AI';
    BtnTabPrivacy.Font.Style := [fsBold];
  end
  else
  begin
    BtnTabPrivacy.Caption := 'Privacy & AI';
    BtnTabPrivacy.Font.Style := [];
  end;

  if TabIdx = 2 then
  begin
    BtnTabFullEula.Caption := '✓  Full Legal Text';
    BtnTabFullEula.Font.Style := [fsBold];
  end
  else
  begin
    BtnTabFullEula.Caption := 'Full Legal Text';
    BtnTabFullEula.Font.Style := [];
  end;

  PnlViewHighlights.Visible := (TabIdx = 0);
  PnlViewPrivacy.Visible    := (TabIdx = 1);
  PnlViewFullEula.Visible   := (TabIdx = 2);

  if TabIdx = 0 then
    LblTermsSub.Caption := 'Key consumer protections, local-first commitments, and license rights at a glance.'
  else if TabIdx = 1 then
    LblTermsSub.Caption := 'On-device document processing, optional AI workspace controls, and privacy guarantees.'
  else
  begin
    LblTermsSub.Caption := 'Ocal Office license from Gaming Network Studio.';
    WizardForm.LicenseMemo.Show;
  end;
end;

procedure TabHighlightsClick(Sender: TObject);
begin
  SetTermsTabState(0);
end;

procedure TabPrivacyClick(Sender: TObject);
begin
  SetTermsTabState(1);
end;

procedure TabFullEulaClick(Sender: TObject);
begin
  SetTermsTabState(2);
end;

procedure ChkAcceptTermsClick(Sender: TObject);
begin
  BtnAcceptFromTerms.Enabled := ChkAcceptTerms.Checked;
end;

procedure CreateFeatureCard(ParentPnl: TPanel; LeftPx, TopPx, WidthPx, HeightPx: Integer; BadgeTxt, TitleTxt, DescTxt: string);
var
  BorderPnl, InnerPnl: TPanel;
  LblBadge, LblTitle, LblDesc: TLabel;
begin
  BorderPnl := TPanel.Create(WizardForm);
  BorderPnl.Parent := ParentPnl;
  BorderPnl.SetBounds(LeftPx, TopPx, WidthPx, HeightPx);
  BorderPnl.Color := $E2E8F0;
  BorderPnl.BevelOuter := bvNone;

  InnerPnl := TPanel.Create(WizardForm);
  InnerPnl.Parent := BorderPnl;
  InnerPnl.SetBounds(ScaleX(1), ScaleY(1), BorderPnl.Width - ScaleX(2), BorderPnl.Height - ScaleY(2));
  InnerPnl.Color := COLOR_BOX_BG;
  InnerPnl.BevelOuter := bvNone;

  LblBadge := TLabel.Create(WizardForm);
  LblBadge.Parent := InnerPnl;
  LblBadge.ShowAccelChar := False;
  LblBadge.Caption := BadgeTxt;
  LblBadge.Font.Name := 'Segoe UI';
  LblBadge.Font.Size := 7;
  LblBadge.Font.Style := [fsBold];
  LblBadge.Font.Color := COLOR_ACCENT;
  LblBadge.Left := ScaleX(12);
  LblBadge.Top := ScaleY(9);

  LblTitle := TLabel.Create(WizardForm);
  LblTitle.Parent := InnerPnl;
  LblTitle.ShowAccelChar := False;
  LblTitle.Caption := TitleTxt;
  LblTitle.Font.Name := 'Segoe UI';
  LblTitle.Font.Size := 9;
  LblTitle.Font.Style := [fsBold];
  LblTitle.Font.Color := COLOR_TEXT;
  LblTitle.Left := ScaleX(12);
  LblTitle.Top := ScaleY(25);

  LblDesc := TLabel.Create(WizardForm);
  LblDesc.Parent := InnerPnl;
  LblDesc.ShowAccelChar := False;
  LblDesc.Caption := DescTxt;
  LblDesc.Font.Name := 'Segoe UI';
  LblDesc.Font.Size := 8;
  LblDesc.Font.Color := COLOR_MUTED;
  LblDesc.WordWrap := True;
  LblDesc.Left := ScaleX(12);
  LblDesc.Top := ScaleY(45);
  LblDesc.Width := InnerPnl.Width - ScaleX(24);
end;

procedure BtnViewTermsClick(Sender: TObject);
begin
  PnlWelcome.Hide;
  PnlTerms.Show;
  WizardForm.ClientHeight := ScaleY(500);
  PnlMain.Height := WizardForm.ClientHeight;
  PnlTerms.Height := WizardForm.ClientHeight;
  SetTermsTabState(0);
end;

procedure BtnBackFromTermsClick(Sender: TObject);
begin
  PnlTerms.Hide;
  PnlWelcome.Show;
  if OptionsVisible then
    WizardForm.ClientHeight := ScaleY(464)
  else
    WizardForm.ClientHeight := ScaleY(256);
  PnlMain.Height := WizardForm.ClientHeight;
  PnlWelcome.Height := WizardForm.ClientHeight;
end;

procedure BtnOpenLicenseExternalClick(Sender: TObject);
var
  LicenseFile: string;
  ErrorCode: Integer;
begin
  LicenseFile := ExpandConstant('{tmp}\LICENSE');
  if not FileExists(LicenseFile) then
    ExtractTemporaryFile('LICENSE');
  ShellExec('open', 'notepad.exe', '"' + LicenseFile + '"', '', SW_SHOWNORMAL, ewNoWait, ErrorCode);
end;

procedure BtnInstallClick(Sender: TObject);
var
  Comps, Tasks: string;
begin
  PnlTerms.Hide;
  if Updating then
  begin
    // Preserve the prior installation's path, components and shortcuts.
    WizardForm.NextButton.OnClick(WizardForm.NextButton);
    Exit;
  end;
  WizardForm.DirEdit.Text := EditPath.Text;

  // Sync components
  Comps := 'core';
  if ChkFileAssoc.Checked then
    Comps := Comps + ',fileassoc';
  if ChkPDFViewer.Checked then
    Comps := Comps + ',pdfviewer';
  WizardSelectComponents(Comps);

  // Sync tasks
  Tasks := '';
  if ChkDesktopIcon.Checked then
    Tasks := Tasks + 'desktopicon';
  if ChkFileAssoc.Checked then
  begin
    if Tasks <> '' then Tasks := Tasks + ',';
    Tasks := Tasks + 'fileassoc';
  end;
  WizardSelectTasks(Tasks);

  WizardForm.NextButton.OnClick(WizardForm.NextButton);
end;

procedure BtnFinishLaunchClick(Sender: TObject);
begin
  WizardForm.NextButton.OnClick(WizardForm.NextButton);
end;

function ShouldSkipPage(PageID: Integer): Boolean;
begin
  if (PageID = wpLicense) or
     (PageID = wpSelectDir) or
     (PageID = wpSelectComponents) or
     (PageID = wpSelectProgramGroup) or
     (PageID = wpSelectTasks) or
     (PageID = wpReady) then
  begin
    Result := True;
  end
  else
    Result := False;
end;

function RelaunchAfterUpdate(): Boolean;
begin
  Result := ExpandConstant('{param:RELAUNCH|0}') = '1';
end;

function IsUpdateMode(): Boolean;
begin
  Result := Updating;
end;

procedure CurInstallProgressChanged(CurProgress, MaxProgress: Integer);
var
  Pct: Integer;
  NewW: Integer;
begin
  if MaxProgress > 0 then
  begin
    Pct := Round(100.0 * CurProgress / MaxProgress);
    NewW := Round(1.0 * PnlProgressTrack.Width * CurProgress / MaxProgress);
    if NewW > PnlProgressTrack.Width then
      NewW := PnlProgressTrack.Width;
    PnlProgressFill.Width := NewW;
    if IsUpdateMode() then
      LblInstallStatus.Caption := 'Updating Ocal Office files...'
    else
      LblInstallStatus.Caption := 'Extracting Ocal Office files...';
    LblProgressPct.Caption := Format('%d%%', [Pct]);
  end;
end;

procedure CurPageChanged(CurPageID: Integer);
begin
  if CurPageID = wpWelcome then
  begin
    PnlWelcome.Show;
    PnlInstalling.Hide;
    PnlFinished.Hide;
  end
  else if CurPageID = wpInstalling then
  begin
    PnlWelcome.Hide;
    PnlTerms.Hide;
    PnlOptionsBorder.Hide;
    PnlInstalling.Show;
    PnlFinished.Hide;
    WizardForm.ClientHeight := ScaleY(176);
    PnlMain.Height := WizardForm.ClientHeight;
    PnlInstalling.Height := WizardForm.ClientHeight;
  end
  else if CurPageID = wpFinished then
  begin
    PnlWelcome.Hide;
    PnlTerms.Hide;
    PnlOptionsBorder.Hide;
    PnlInstalling.Hide;
    PnlFinished.Show;
    WizardForm.ClientHeight := ScaleY(176);
    PnlMain.Height := WizardForm.ClientHeight;
    PnlFinished.Height := WizardForm.ClientHeight;
  end;
end;

procedure CurStepChanged(CurStep: TSetupStep);
begin
  if CurStep = ssPostInstall then
  begin
    // Notify Windows Shell to refresh file associations and icon caches
    SHChangeNotify(SHCNE_ASSOCCHANGED, SHCNF_FLUSH, 0, 0);
  end;
end;

procedure InitializeWizard();
var
  LogoPath: string;
  BannerBorder, BannerInner: TPanel;
  LblBanner: TLabel;
  PnlSeparator: TPanel;
begin
  OptionsVisible := False;
  Updating := (ExpandConstant('{param:UPDATE|0}') = '1') or
    FileExists(AddBackslash(WizardForm.DirEdit.Text) + '{#MyAppExeName}');

  if IsUpdateMode() then
    WizardForm.Caption := 'Ocal Office Update'
  else
    WizardForm.Caption := 'Ocal Office Setup';
  WizardForm.ClientWidth := ScaleX(560);
  WizardForm.ClientHeight := ScaleY(256);
  WizardForm.Position := poScreenCenter;
  WizardForm.Color := clWhite;

  ApplyModernTitleBar(WizardForm.Handle);

  // Hide default wizard chrome
  WizardForm.OuterNotebook.Hide;
  WizardForm.InnerNotebook.Hide;
  WizardForm.Bevel.Hide;
  WizardForm.BeveledLabel.Hide;
  WizardForm.BackButton.Hide;
  WizardForm.NextButton.Hide;
  WizardForm.CancelButton.Hide;

  // ─────────────────────────────────────────────────────────
  //  Canvas Panel (Root Container)
  // ─────────────────────────────────────────────────────────
  PnlMain := TPanel.Create(WizardForm);
  PnlMain.Parent := WizardForm;
  PnlMain.SetBounds(0, 0, WizardForm.ClientWidth, WizardForm.ClientHeight);
  PnlMain.Color := clWhite;
  PnlMain.BevelOuter := bvNone;

  // ─────────────────────────────────────────────────────────
  //  1. WELCOME SCREEN
  // ─────────────────────────────────────────────────────────
  PnlWelcome := TPanel.Create(WizardForm);
  PnlWelcome.Parent := PnlMain;
  PnlWelcome.SetBounds(0, 0, PnlMain.Width, PnlMain.Height);
  PnlWelcome.Color := clWhite;
  PnlWelcome.BevelOuter := bvNone;

  ExtractTemporaryFile('ollie.bmp');
  LogoPath := ExpandConstant('{tmp}\ollie.bmp');

  // Logo — left-aligned hero mark
  if FileExists(LogoPath) then
  begin
    ImgLogo := TBitmapImage.Create(WizardForm);
    ImgLogo.Parent := PnlWelcome;
    ImgLogo.SetBounds(ScaleX(26), ScaleY(6), ScaleX(88), ScaleY(88));
    ImgLogo.Stretch := True;
    ImgLogo.Bitmap.LoadFromFile(LogoPath);
  end;

  // Brand Title — large, bold
  LblBrandTitle := TLabel.Create(WizardForm);
  LblBrandTitle.Parent := PnlWelcome;
  LblBrandTitle.Caption := 'Ocal Office';
  LblBrandTitle.Font.Name := 'Segoe UI';
  LblBrandTitle.Font.Size := 22;
  LblBrandTitle.Font.Color := COLOR_TEXT;
  LblBrandTitle.Font.Style := [fsBold];
  LblBrandTitle.Left := ScaleX(128);
  LblBrandTitle.Top := ScaleY(18);

  // Tagline
  LblBrandSub := TLabel.Create(WizardForm);
  LblBrandSub.Parent := PnlWelcome;
  LblBrandSub.Caption := 'Docs, Sheets, Slides, PDF and more';
  LblBrandSub.Font.Name := 'Segoe UI';
  LblBrandSub.Font.Size := 10;
  LblBrandSub.Font.Color := COLOR_MUTED;
  LblBrandSub.Left := ScaleX(129);
  LblBrandSub.Top := ScaleY(50);

  // Version badge
  LblVersion := TLabel.Create(WizardForm);
  LblVersion.Parent := PnlWelcome;
  LblVersion.Caption := 'Version {#MyAppVersion}  •  Gaming Network Studio';
  LblVersion.Font.Name := 'Segoe UI';
  LblVersion.Font.Size := 8;
  LblVersion.Font.Color := COLOR_ACCENT;
  LblVersion.Font.Style := [fsBold];
  LblVersion.Left := ScaleX(129);
  LblVersion.Top := ScaleY(72);

  // Horizontal Separator
  PnlSeparator := TPanel.Create(WizardForm);
  PnlSeparator.Parent := PnlWelcome;
  PnlSeparator.SetBounds(ScaleX(32), ScaleY(98), ScaleX(496), ScaleY(1));
  PnlSeparator.Color := $E2E8F0;
  PnlSeparator.BevelOuter := bvNone;

  // Primary CTA Button — "Accept and Install"
  BtnInstall := TNewButton.Create(WizardForm);
  BtnInstall.Parent := PnlWelcome;
  BtnInstall.Caption := 'Accept and Install';
  BtnInstall.Font.Name := 'Segoe UI';
  BtnInstall.Font.Size := 11;
  BtnInstall.Font.Style := [fsBold];
  BtnInstall.SetBounds(ScaleX(32), ScaleY(114), ScaleX(496), ScaleY(42));
  BtnInstall.OnClick := @BtnInstallClick;

  // Legal Section
  LblLegal := TLabel.Create(WizardForm);
  LblLegal.Parent := PnlWelcome;
  LblLegal.Caption := 'By clicking "Accept and Install", you agree to the Ocal Office License Agreement';
  LblLegal.Font.Name := 'Segoe UI';
  LblLegal.Font.Size := 8;
  LblLegal.Font.Color := COLOR_MUTED;
  LblLegal.Left := ScaleX(32);
  LblLegal.Top := ScaleY(166);
  LblLegal.AutoSize := True;
  LblLegal.Cursor := crHand;
  LblLegal.OnClick := @BtnViewTermsClick;

  LblLegal2 := TLabel.Create(WizardForm);
  LblLegal2.Parent := PnlWelcome;
  LblLegal2.Caption := 'Review the license and privacy details below.';
  LblLegal2.Font.Name := 'Segoe UI';
  LblLegal2.Font.Size := 8;
  LblLegal2.Font.Color := COLOR_MUTED;
  LblLegal2.Left := ScaleX(32);
  LblLegal2.Top := ScaleY(184);
  LblLegal2.AutoSize := True;
  LblLegal2.Cursor := crHand;
  LblLegal2.OnClick := @BtnViewTermsClick;

  // Bottom Links Row — Options + View Terms
  BtnToggleOptions := TLabel.Create(WizardForm);
  BtnToggleOptions.Parent := PnlWelcome;
  BtnToggleOptions.Caption := 'Installation options ▾';
  BtnToggleOptions.Font.Name := 'Segoe UI';
  BtnToggleOptions.Font.Size := 8;
  BtnToggleOptions.Font.Color := COLOR_ACCENT;
  BtnToggleOptions.Font.Style := [fsBold];
  BtnToggleOptions.Cursor := crHand;
  BtnToggleOptions.Left := ScaleX(32);
  BtnToggleOptions.Top := ScaleY(208);
  BtnToggleOptions.OnClick := @BtnToggleOptionsClick;
  if Updating then
  begin
    LblBrandTitle.Caption := 'Update Ocal Office';
    LblBrandSub.Caption := 'Keep your settings and shortcuts.';
    BtnInstall.Caption := 'Accept and Update';
    BtnToggleOptions.Hide;
    LblLegal.Caption := 'By clicking "Accept and Update", you agree to the Ocal Office License Agreement.';
  end;

  BtnViewTermsTopLink := TLabel.Create(WizardForm);
  BtnViewTermsTopLink.Parent := PnlWelcome;
  BtnViewTermsTopLink.ShowAccelChar := False;
  BtnViewTermsTopLink.Caption := 'Read Full License & Privacy Terms ↗';
  BtnViewTermsTopLink.Font.Name := 'Segoe UI';
  BtnViewTermsTopLink.Font.Size := 8;
  BtnViewTermsTopLink.Font.Color := COLOR_ACCENT;
  BtnViewTermsTopLink.Font.Style := [fsBold, fsUnderline];
  BtnViewTermsTopLink.Cursor := crHand;
  BtnViewTermsTopLink.Left := ScaleX(308);
  BtnViewTermsTopLink.Top := ScaleY(208);
  BtnViewTermsTopLink.OnClick := @BtnViewTermsClick;

  // ─────────────────────────────────────────────────────────
  //  OPTIONS PANEL (Expandable Card)
  // ─────────────────────────────────────────────────────────
  PnlOptionsBorder := TPanel.Create(WizardForm);
  PnlOptionsBorder.Parent := PnlWelcome;
  PnlOptionsBorder.SetBounds(ScaleX(24), ScaleY(234), ScaleX(512), ScaleY(210));
  PnlOptionsBorder.Color := $E2E8F0;
  PnlOptionsBorder.BevelOuter := bvNone;
  PnlOptionsBorder.Visible := False;

  PnlOptions := TPanel.Create(WizardForm);
  PnlOptions.Parent := PnlOptionsBorder;
  PnlOptions.SetBounds(ScaleX(1), ScaleY(1), PnlOptionsBorder.Width - ScaleX(2), PnlOptionsBorder.Height - ScaleY(2));
  PnlOptions.Color := COLOR_BOX_BG;
  PnlOptions.BevelOuter := bvNone;

  // Section: Folder Selection
  LblPathTitle := TLabel.Create(WizardForm);
  LblPathTitle.Parent := PnlOptions;
  LblPathTitle.Caption := 'INSTALLATION LOCATION';
  LblPathTitle.Font.Name := 'Segoe UI';
  LblPathTitle.Font.Color := COLOR_HEADER;
  LblPathTitle.Font.Size := 8;
  LblPathTitle.Font.Style := [fsBold];
  LblPathTitle.Left := ScaleX(16);
  LblPathTitle.Top := ScaleY(14);

  EditPath := TNewEdit.Create(WizardForm);
  EditPath.Parent := PnlOptions;
  EditPath.Text := WizardForm.DirEdit.Text;
  EditPath.Font.Name := 'Segoe UI';
  EditPath.Font.Size := 9;
  EditPath.SetBounds(ScaleX(16), ScaleY(34), ScaleX(388), ScaleY(26));

  BtnBrowse := TNewButton.Create(WizardForm);
  BtnBrowse.Parent := PnlOptions;
  BtnBrowse.Caption := 'Browse...';
  BtnBrowse.Font.Name := 'Segoe UI';
  BtnBrowse.Font.Size := 8;
  BtnBrowse.Font.Style := [fsBold];
  BtnBrowse.SetBounds(ScaleX(414), ScaleY(33), ScaleX(86), ScaleY(28));
  BtnBrowse.OnClick := @BtnBrowseClick;

  // Divider
  Sep1 := TBevel.Create(WizardForm);
  Sep1.Parent := PnlOptions;
  Sep1.Shape := bsTopLine;
  Sep1.SetBounds(ScaleX(16), ScaleY(72), PnlOptions.Width - ScaleX(32), ScaleY(2));

  // Option Row 1
  ChkFileAssoc := TNewCheckBox.Create(WizardForm);
  ChkFileAssoc.Parent := PnlOptions;
  ChkFileAssoc.Caption := 'Associate Office documents';
  ChkFileAssoc.Checked := True;
  ChkFileAssoc.Font.Name := 'Segoe UI';
  ChkFileAssoc.Font.Size := 9;
  ChkFileAssoc.Font.Style := [fsBold];
  ChkFileAssoc.Left := ScaleX(16);
  ChkFileAssoc.Top := ScaleY(84);
  ChkFileAssoc.Width := ScaleX(240);

  LblFileAssocSub := TLabel.Create(WizardForm);
  LblFileAssocSub.Parent := PnlOptions;
  LblFileAssocSub.Caption := 'Open .docx, .xlsx, .pptx & .md in Ocal';
  LblFileAssocSub.Font.Name := 'Segoe UI';
  LblFileAssocSub.Font.Size := 8;
  LblFileAssocSub.Font.Color := COLOR_HINT;
  LblFileAssocSub.Left := ScaleX(36);
  LblFileAssocSub.Top := ScaleY(104);

  ChkDesktopIcon := TNewCheckBox.Create(WizardForm);
  ChkDesktopIcon.Parent := PnlOptions;
  ChkDesktopIcon.Caption := 'Create desktop shortcut';
  ChkDesktopIcon.Checked := True;
  ChkDesktopIcon.Font.Name := 'Segoe UI';
  ChkDesktopIcon.Font.Size := 9;
  ChkDesktopIcon.Font.Style := [fsBold];
  ChkDesktopIcon.Left := ScaleX(264);
  ChkDesktopIcon.Top := ScaleY(84);
  ChkDesktopIcon.Width := ScaleX(240);

  LblDesktopSub := TLabel.Create(WizardForm);
  LblDesktopSub.Parent := PnlOptions;
  LblDesktopSub.Caption := 'Quick access from your desktop';
  LblDesktopSub.Font.Name := 'Segoe UI';
  LblDesktopSub.Font.Size := 8;
  LblDesktopSub.Font.Color := COLOR_HINT;
  LblDesktopSub.Left := ScaleX(284);
  LblDesktopSub.Top := ScaleY(104);

  // Option Row 2
  ChkPDFViewer := TNewCheckBox.Create(WizardForm);
  ChkPDFViewer.Parent := PnlOptions;
  ChkPDFViewer.Caption := 'Enable built-in PDF viewer';
  ChkPDFViewer.Checked := True;
  ChkPDFViewer.Font.Name := 'Segoe UI';
  ChkPDFViewer.Font.Size := 9;
  ChkPDFViewer.Font.Style := [fsBold];
  ChkPDFViewer.Left := ScaleX(16);
  ChkPDFViewer.Top := ScaleY(134);
  ChkPDFViewer.Width := ScaleX(240);

  LblPDFSub := TLabel.Create(WizardForm);
  LblPDFSub.Parent := PnlOptions;
  LblPDFSub.Caption := 'Fast viewing & editing for PDF files';
  LblPDFSub.Font.Name := 'Segoe UI';
  LblPDFSub.Font.Size := 8;
  LblPDFSub.Font.Color := COLOR_HINT;
  LblPDFSub.Left := ScaleX(36);
  LblPDFSub.Top := ScaleY(154);

  ChkAllUsers := TNewCheckBox.Create(WizardForm);
  ChkAllUsers.Parent := PnlOptions;
  ChkAllUsers.Caption := 'Install for all users';
  ChkAllUsers.Checked := IsAdminInstallMode;
  ChkAllUsers.Enabled := False;
  ChkAllUsers.Font.Name := 'Segoe UI';
  ChkAllUsers.Font.Size := 9;
  ChkAllUsers.Font.Style := [fsBold];
  ChkAllUsers.Left := ScaleX(264);
  ChkAllUsers.Top := ScaleY(134);
  ChkAllUsers.Width := ScaleX(240);
  ChkAllUsers.OnClick := @ChkAllUsersClick;

  LblAllUsersSub := TLabel.Create(WizardForm);
  LblAllUsersSub.Parent := PnlOptions;
  LblAllUsersSub.Caption := 'Use /ALLUSERS for system-wide setup';
  LblAllUsersSub.Font.Name := 'Segoe UI';
  LblAllUsersSub.Font.Size := 8;
  LblAllUsersSub.Font.Color := COLOR_HINT;
  LblAllUsersSub.Left := ScaleX(284);
  LblAllUsersSub.Top := ScaleY(154);

  // ─────────────────────────────────────────────────────────
  //  TERMS & CONDITIONS SCREEN
  // ─────────────────────────────────────────────────────────
  PnlTerms := TPanel.Create(WizardForm);
  PnlTerms.Parent := PnlMain;
  PnlTerms.SetBounds(0, 0, PnlMain.Width, ScaleY(496));
  PnlTerms.Color := clWhite;
  PnlTerms.BevelOuter := bvNone;
  PnlTerms.Visible := False;

  LblTermsTitle := TLabel.Create(WizardForm);
  LblTermsTitle.Parent := PnlTerms;
  LblTermsTitle.ShowAccelChar := False;
  LblTermsTitle.Caption := 'License Agreement & Privacy Commitments';
  LblTermsTitle.Font.Name := 'Segoe UI';
  LblTermsTitle.Font.Size := 13;
  LblTermsTitle.Font.Style := [fsBold];
  LblTermsTitle.Font.Color := COLOR_TEXT;
  LblTermsTitle.Left := ScaleX(28);
  LblTermsTitle.Top := ScaleY(14);

  LblTermsSub := TLabel.Create(WizardForm);
  LblTermsSub.Parent := PnlTerms;
  LblTermsSub.Caption := 'Key consumer protections, local-first commitments, and license rights at a glance.';
  LblTermsSub.Font.Name := 'Segoe UI';
  LblTermsSub.Font.Size := 8;
  LblTermsSub.Font.Color := COLOR_MUTED;
  LblTermsSub.Left := ScaleX(28);
  LblTermsSub.Top := ScaleY(38);

  BtnOpenLicenseExternal := TLabel.Create(WizardForm);
  BtnOpenLicenseExternal.Parent := PnlTerms;
  BtnOpenLicenseExternal.ShowAccelChar := False;
  BtnOpenLicenseExternal.Caption := 'Open in editor ↗';
  BtnOpenLicenseExternal.Font.Name := 'Segoe UI';
  BtnOpenLicenseExternal.Font.Size := 8;
  BtnOpenLicenseExternal.Font.Color := COLOR_ACCENT;
  BtnOpenLicenseExternal.Font.Style := [fsBold, fsUnderline];
  BtnOpenLicenseExternal.Cursor := crHand;
  BtnOpenLicenseExternal.Left := ScaleX(420);
  BtnOpenLicenseExternal.Top := ScaleY(16);
  BtnOpenLicenseExternal.OnClick := @BtnOpenLicenseExternalClick;

  // Tab Bar Buttons
  BtnTabHighlights := TNewButton.Create(WizardForm);
  BtnTabHighlights.Parent := PnlTerms;
  BtnTabHighlights.Caption := 'Key Highlights';
  BtnTabHighlights.Font.Name := 'Segoe UI';
  BtnTabHighlights.Font.Size := 9;
  BtnTabHighlights.SetBounds(ScaleX(28), ScaleY(56), ScaleX(160), ScaleY(32));
  BtnTabHighlights.OnClick := @TabHighlightsClick;

  BtnTabPrivacy := TNewButton.Create(WizardForm);
  BtnTabPrivacy.Parent := PnlTerms;
  BtnTabPrivacy.Caption := 'Privacy & AI';
  BtnTabPrivacy.Font.Name := 'Segoe UI';
  BtnTabPrivacy.Font.Size := 9;
  BtnTabPrivacy.SetBounds(ScaleX(200), ScaleY(56), ScaleX(160), ScaleY(32));
  BtnTabPrivacy.OnClick := @TabPrivacyClick;

  BtnTabFullEula := TNewButton.Create(WizardForm);
  BtnTabFullEula.Parent := PnlTerms;
  BtnTabFullEula.Caption := 'Full Legal Text';
  BtnTabFullEula.Font.Name := 'Segoe UI';
  BtnTabFullEula.Font.Size := 9;
  BtnTabFullEula.SetBounds(ScaleX(372), ScaleY(56), ScaleX(160), ScaleY(32));
  BtnTabFullEula.OnClick := @TabFullEulaClick;

  // View 1: Highlights (Bento Card Grid)
  PnlViewHighlights := TPanel.Create(WizardForm);
  PnlViewHighlights.Parent := PnlTerms;
  PnlViewHighlights.SetBounds(ScaleX(28), ScaleY(96), ScaleX(504), ScaleY(310));
  PnlViewHighlights.Color := clWhite;
  PnlViewHighlights.BevelOuter := bvNone;

  CreateFeatureCard(PnlViewHighlights, 0, 0, ScaleX(247), ScaleY(120),
    'LOCAL-FIRST STORAGE', 'Your Files Stay Yours',
    'Documents, spreadsheets, presentations, and PDFs are stored and edited directly on your device with no mandatory cloud lock-in.');

  CreateFeatureCard(PnlViewHighlights, ScaleX(257), 0, ScaleX(247), ScaleY(120),
    'COMPLETE SUITE', 'Docs, Sheets & Slides',
    'Full native support for DOCX, XLSX, PPTX, PDF, Markdown, and CSV with hardware-accelerated rendering and calculation.');

  CreateFeatureCard(PnlViewHighlights, 0, ScaleY(128), ScaleX(247), ScaleY(120),
    'OCAL OFFICE LICENSE', 'Usage terms',
    'Read the full license for permitted uses, ownership and distribution terms.');

  CreateFeatureCard(PnlViewHighlights, ScaleX(257), ScaleY(128), ScaleX(247), ScaleY(120),
    'OCAL AI WORKSPACE', 'Private & On-Demand',
    'AI writing, summarizing, and spreadsheet assistance run strictly when you invoke them using your signed-in GNS account.');

  // Bottom Banner
  BannerBorder := TPanel.Create(WizardForm);
  BannerBorder.Parent := PnlViewHighlights;
  BannerBorder.SetBounds(0, ScaleY(258), ScaleX(504), ScaleY(44));
  BannerBorder.Color := $E2E8F0;
  BannerBorder.BevelOuter := bvNone;

  BannerInner := TPanel.Create(WizardForm);
  BannerInner.Parent := BannerBorder;
  BannerInner.SetBounds(ScaleX(1), ScaleY(1), BannerBorder.Width - ScaleX(2), BannerBorder.Height - ScaleY(2));
  BannerInner.Color := $ECFDF5;
  BannerInner.BevelOuter := bvNone;

  LblBanner := TLabel.Create(WizardForm);
  LblBanner.Parent := BannerInner;
  LblBanner.ShowAccelChar := False;
  LblBanner.Caption := 'Ocal Office  •  Gaming Network Studio';
  LblBanner.Font.Name := 'Segoe UI';
  LblBanner.Font.Size := 8;
  LblBanner.Font.Style := [fsBold];
  LblBanner.Font.Color := $047857;
  LblBanner.Left := ScaleX(12);
  LblBanner.Top := ScaleY(13);

  // View 2: Privacy Deep Dive
  PnlViewPrivacy := TPanel.Create(WizardForm);
  PnlViewPrivacy.Parent := PnlTerms;
  PnlViewPrivacy.SetBounds(ScaleX(28), ScaleY(96), ScaleX(504), ScaleY(310));
  PnlViewPrivacy.Color := clWhite;
  PnlViewPrivacy.BevelOuter := bvNone;
  PnlViewPrivacy.Visible := False;

  CreateFeatureCard(PnlViewPrivacy, 0, 0, ScaleX(504), ScaleY(96),
    'ON-DEVICE DOCUMENT ENGINE', 'Offline Editing & Rendering',
    'All document parsing, layout, formula evaluation, and PDF rendering execute locally on your PC. Your files are never uploaded unless you explicitly use an online AI action.');

  CreateFeatureCard(PnlViewPrivacy, 0, ScaleY(104), ScaleX(504), ScaleY(96),
    'OCAL ACCOUNT & CREDENTIALS', 'Secure Local Session Storage',
    'Authentication tokens for Ocal AI are stored locally on your machine using OS-protected storage and can be signed out or cleared at any time.');

  CreateFeatureCard(PnlViewPrivacy, 0, ScaleY(208), ScaleX(504), ScaleY(96),
    'TRANSPARENT OPEN SOURCE', 'Inspectable & Verifiable',
    'Built by Gaming Network Studio on open standards. You retain full ownership and control over every file created or opened in Ocal Office.');

  // View 3: Full Legal Text (Rich Text Viewer)
  PnlViewFullEula := TPanel.Create(WizardForm);
  PnlViewFullEula.Parent := PnlTerms;
  PnlViewFullEula.SetBounds(ScaleX(28), ScaleY(96), ScaleX(504), ScaleY(310));
  PnlViewFullEula.Color := clWhite;
  PnlViewFullEula.BevelOuter := bvNone;
  PnlViewFullEula.Visible := False;

  PnlTermsBorder := TPanel.Create(WizardForm);
  PnlTermsBorder.Parent := PnlViewFullEula;
  PnlTermsBorder.SetBounds(0, 0, ScaleX(504), ScaleY(310));
  PnlTermsBorder.Color := $E2E8F0;
  PnlTermsBorder.BevelOuter := bvNone;

  PnlTermsInner := TPanel.Create(WizardForm);
  PnlTermsInner.Parent := PnlTermsBorder;
  PnlTermsInner.SetBounds(ScaleX(1), ScaleY(1), PnlTermsBorder.Width - ScaleX(2), PnlTermsBorder.Height - ScaleY(2));
  PnlTermsInner.Color := clWhite;
  PnlTermsInner.BevelOuter := bvNone;

  WizardForm.LicenseMemo.Parent := PnlTermsInner;
  WizardForm.LicenseMemo.SetBounds(ScaleX(10), ScaleY(10), PnlTermsInner.Width - ScaleX(20), PnlTermsInner.Height - ScaleY(20));
  WizardForm.LicenseMemo.BorderStyle := bsNone;
  WizardForm.LicenseMemo.Color := clWhite;
  WizardForm.LicenseMemo.ReadOnly := True;
  WizardForm.LicenseMemo.ScrollBars := ssVertical;

  // Bottom Action Bar
  ChkAcceptTerms := TNewCheckBox.Create(WizardForm);
  ChkAcceptTerms.Parent := PnlTerms;
  ChkAcceptTerms.Caption := 'I agree to the Ocal Office License Agreement and Privacy Commitments';
  ChkAcceptTerms.Checked := True;
  ChkAcceptTerms.Font.Name := 'Segoe UI';
  ChkAcceptTerms.Font.Size := 9;
  ChkAcceptTerms.Font.Style := [fsBold];
  ChkAcceptTerms.SetBounds(ScaleX(28), ScaleY(414), ScaleX(504), ScaleY(20));
  ChkAcceptTerms.OnClick := @ChkAcceptTermsClick;

  BtnBackFromTerms := TNewButton.Create(WizardForm);
  BtnBackFromTerms.Parent := PnlTerms;
  BtnBackFromTerms.Caption := '← Back';
  BtnBackFromTerms.Font.Name := 'Segoe UI';
  BtnBackFromTerms.Font.Size := 9;
  BtnBackFromTerms.SetBounds(ScaleX(28), ScaleY(444), ScaleX(120), ScaleY(38));
  BtnBackFromTerms.OnClick := @BtnBackFromTermsClick;

  BtnAcceptFromTerms := TNewButton.Create(WizardForm);
  BtnAcceptFromTerms.Parent := PnlTerms;
  BtnAcceptFromTerms.Caption := BtnInstall.Caption;
  BtnAcceptFromTerms.Font.Name := 'Segoe UI';
  BtnAcceptFromTerms.Font.Size := 10;
  BtnAcceptFromTerms.Font.Style := [fsBold];
  BtnAcceptFromTerms.SetBounds(ScaleX(372), ScaleY(444), ScaleX(160), ScaleY(38));
  BtnAcceptFromTerms.OnClick := @BtnInstallClick;

  // ─────────────────────────────────────────────────────────
  //  2. INSTALLING SCREEN
  // ─────────────────────────────────────────────────────────
  PnlInstalling := TPanel.Create(WizardForm);
  PnlInstalling.Parent := PnlMain;
  PnlInstalling.SetBounds(0, 0, PnlMain.Width, PnlMain.Height);
  PnlInstalling.Color := clWhite;
  PnlInstalling.BevelOuter := bvNone;
  PnlInstalling.Visible := False;

  if FileExists(LogoPath) then
  begin
    ImgInstallLogo := TBitmapImage.Create(WizardForm);
    ImgInstallLogo.Parent := PnlInstalling;
    ImgInstallLogo.SetBounds(ScaleX(18), ScaleY(22), ScaleX(130), ScaleY(130));
    ImgInstallLogo.Stretch := True;
    ImgInstallLogo.Bitmap.LoadFromFile(LogoPath);
  end;

  LblInstallTitle := TLabel.Create(WizardForm);
  LblInstallTitle.Parent := PnlInstalling;
  if IsUpdateMode() then
    LblInstallTitle.Caption := 'Updating Ocal Office...'
  else
    LblInstallTitle.Caption := 'Installing Ocal Office...';
  LblInstallTitle.Font.Name := 'Segoe UI';
  LblInstallTitle.Font.Size := 16;
  LblInstallTitle.Font.Color := COLOR_TEXT;
  LblInstallTitle.Font.Style := [fsBold];
  LblInstallTitle.Left := ScaleX(166);
  LblInstallTitle.Top := ScaleY(39);

  LblInstallStatus := TLabel.Create(WizardForm);
  LblInstallStatus.Parent := PnlInstalling;
  if IsUpdateMode() then
    LblInstallStatus.Caption := 'Updating Ocal Office to v{#MyAppVersion}...'
  else
    LblInstallStatus.Caption := 'Preparing Ocal Office files...';
  LblInstallStatus.Font.Name := 'Segoe UI';
  LblInstallStatus.Font.Color := COLOR_MUTED;
  LblInstallStatus.Font.Size := 9;
  LblInstallStatus.Left := ScaleX(167);
  LblInstallStatus.Top := ScaleY(79);
  LblInstallStatus.Width := ScaleX(360);

  LblProgressPct := TLabel.Create(WizardForm);
  LblProgressPct.Parent := PnlInstalling;
  LblProgressPct.Caption := '0%';
  LblProgressPct.Font.Name := 'Segoe UI';
  LblProgressPct.Font.Color := COLOR_ACCENT;
  LblProgressPct.Font.Size := 9;
  LblProgressPct.Font.Style := [fsBold];
  LblProgressPct.Alignment := taRightJustify;
  LblProgressPct.SetBounds(ScaleX(468), ScaleY(79), ScaleX(60), ScaleY(18));

  // Modern Progress Bar
  PnlProgressTrack := TPanel.Create(WizardForm);
  PnlProgressTrack.Parent := PnlInstalling;
  PnlProgressTrack.SetBounds(ScaleX(167), ScaleY(110), ScaleX(361), ScaleY(8));
  PnlProgressTrack.Color := $00E2E8F0;
  PnlProgressTrack.BevelOuter := bvNone;

  PnlProgressFill := TPanel.Create(WizardForm);
  PnlProgressFill.Parent := PnlProgressTrack;
  PnlProgressFill.SetBounds(0, 0, 0, PnlProgressTrack.Height);
  PnlProgressFill.Color := COLOR_ACCENT;
  PnlProgressFill.BevelOuter := bvNone;

  // ─────────────────────────────────────────────────────────
  //  3. FINISHED SCREEN
  // ─────────────────────────────────────────────────────────
  PnlFinished := TPanel.Create(WizardForm);
  PnlFinished.Parent := PnlMain;
  PnlFinished.SetBounds(0, 0, PnlMain.Width, PnlMain.Height);
  PnlFinished.Color := clWhite;
  PnlFinished.BevelOuter := bvNone;
  PnlFinished.Visible := False;

  if FileExists(LogoPath) then
  begin
    ImgFinishLogo := TBitmapImage.Create(WizardForm);
    ImgFinishLogo.Parent := PnlFinished;
    ImgFinishLogo.SetBounds(ScaleX(18), ScaleY(22), ScaleX(130), ScaleY(130));
    ImgFinishLogo.Stretch := True;
    ImgFinishLogo.Bitmap.LoadFromFile(LogoPath);
  end;

  LblFinishedTitle := TLabel.Create(WizardForm);
  LblFinishedTitle.Parent := PnlFinished;
  LblFinishedTitle.Caption := 'Ocal Office is ready';
  LblFinishedTitle.Font.Name := 'Segoe UI';
  LblFinishedTitle.Font.Size := 18;
  LblFinishedTitle.Font.Color := COLOR_TEXT;
  LblFinishedTitle.Font.Style := [fsBold];
  LblFinishedTitle.Left := ScaleX(166);
  LblFinishedTitle.Top := ScaleY(22);

  LblFinishedSub := TLabel.Create(WizardForm);
  LblFinishedSub.Parent := PnlFinished;
  LblFinishedSub.Caption := 'Version {#MyAppVersion} is installed.';
  LblFinishedSub.Font.Name := 'Segoe UI';
  LblFinishedSub.Font.Color := COLOR_MUTED;
  LblFinishedSub.Font.Size := 9;
  LblFinishedSub.Left := ScaleX(167);
  LblFinishedSub.Top := ScaleY(60);

  BtnFinishLaunch := TNewButton.Create(WizardForm);
  BtnFinishLaunch.Parent := PnlFinished;
  BtnFinishLaunch.Caption := 'Launch Ocal Office';
  BtnFinishLaunch.Font.Name := 'Segoe UI';
  BtnFinishLaunch.Font.Size := 11;
  BtnFinishLaunch.Font.Style := [fsBold];
  BtnFinishLaunch.SetBounds(ScaleX(167), ScaleY(96), ScaleX(276), ScaleY(40));
  BtnFinishLaunch.OnClick := @BtnFinishLaunchClick;
end;

procedure OpenFeedbackMail(Sender: TObject);
var
  ErrorCode: Integer;
  MailUrl: string;
begin
  MailUrl := 'mailto:gaming.network.studio.mg@gmail.com?subject=Ocal%20Office%20Feedback%20%26%20Improvements&body=Hi%20Gaming%20Network%20Studio%20Team%2C%0A%0AI%20have%20some%20feedback%20or%20suggestions%20for%20Ocal%20Office%3A%0A%0A';
  ShellExec('open', MailUrl, '', '', SW_SHOWNORMAL, ewNoWait, ErrorCode);
end;

function InitializeUninstall(): Boolean;
var
  UninstConfirmForm: TSetupForm;
  ImgUninstLogo: TBitmapImage;
  LblTitle, LblSub, LblFeedbackHint, LblFeedbackEmail: TLabel;
  PnlFeedbackBorder, PnlFeedbackCard: TPanel;
  BtnKeep, BtnUninstall, BtnFeedback: TNewButton;
  LogoPath: string;
  ErrorCode: Integer;
begin
  Result := False;

  // Silently proceed if silent uninstall flag was passed
  if UninstallSilent then
  begin
    Result := True;
    Exit;
  end;

  UninstConfirmForm := CreateCustomForm(ScaleX(540), ScaleY(260), False, False);
  try
    UninstConfirmForm.Caption := 'Ocal Office Uninstall';
    UninstConfirmForm.Position := poScreenCenter;
    UninstConfirmForm.Color := clWhite;

    ApplyModernTitleBar(UninstConfirmForm.Handle);

    LogoPath := ExpandConstant('{app}\installer_logo.bmp');
    if FileExists(LogoPath) then
    begin
      ImgUninstLogo := TBitmapImage.Create(UninstConfirmForm);
      ImgUninstLogo.Parent := UninstConfirmForm;
      ImgUninstLogo.SetBounds(ScaleX(32), ScaleY(24), ScaleX(52), ScaleY(52));
      ImgUninstLogo.Stretch := True;
      ImgUninstLogo.Bitmap.LoadFromFile(LogoPath);
    end;

    LblTitle := TLabel.Create(UninstConfirmForm);
    LblTitle.Parent := UninstConfirmForm;
    LblTitle.Caption := 'Uninstall Ocal Office?';
    LblTitle.Font.Name := 'Segoe UI';
    LblTitle.Font.Size := 16;
    LblTitle.Font.Color := COLOR_TEXT;
    LblTitle.Font.Style := [fsBold];
    LblTitle.SetBounds(ScaleX(100), ScaleY(22), ScaleX(410), ScaleY(28));

    LblSub := TLabel.Create(UninstConfirmForm);
    LblSub.Parent := UninstConfirmForm;
    LblSub.Caption := 'Are you sure you want to completely remove Ocal Office and all of its components from your PC?';
    LblSub.Font.Name := 'Segoe UI';
    LblSub.Font.Color := COLOR_MUTED;
    LblSub.Font.Size := 9;
    LblSub.WordWrap := True;
    LblSub.SetBounds(ScaleX(102), ScaleY(52), ScaleX(410), ScaleY(36));

    // Modern feedback card with subtle border
    PnlFeedbackBorder := TPanel.Create(UninstConfirmForm);
    PnlFeedbackBorder.Parent := UninstConfirmForm;
    PnlFeedbackBorder.SetBounds(ScaleX(32), ScaleY(98), ScaleX(476), ScaleY(86));
    PnlFeedbackBorder.Color := $E2E8F0;
    PnlFeedbackBorder.BevelOuter := bvNone;

    PnlFeedbackCard := TPanel.Create(UninstConfirmForm);
    PnlFeedbackCard.Parent := PnlFeedbackBorder;
    PnlFeedbackCard.SetBounds(ScaleX(1), ScaleY(1), PnlFeedbackBorder.Width - ScaleX(2), PnlFeedbackBorder.Height - ScaleY(2));
    PnlFeedbackCard.Color := COLOR_BOX_BG;
    PnlFeedbackCard.BevelOuter := bvNone;

    LblFeedbackHint := TLabel.Create(UninstConfirmForm);
    LblFeedbackHint.Parent := PnlFeedbackCard;
    LblFeedbackHint.Caption := 'Help us improve! Send your feedback or report an issue:';
    LblFeedbackHint.Font.Name := 'Segoe UI';
    LblFeedbackHint.Font.Size := 8;
    LblFeedbackHint.Font.Color := COLOR_MUTED;
    LblFeedbackHint.SetBounds(ScaleX(14), ScaleY(12), ScaleX(440), ScaleY(18));

    LblFeedbackEmail := TLabel.Create(UninstConfirmForm);
    LblFeedbackEmail.Parent := PnlFeedbackCard;
    LblFeedbackEmail.Caption := '✉ gaming.network.studio.mg@gmail.com';
    LblFeedbackEmail.Font.Name := 'Segoe UI';
    LblFeedbackEmail.Font.Size := 9;
    LblFeedbackEmail.Font.Style := [fsBold, fsUnderline];
    LblFeedbackEmail.Font.Color := COLOR_ACCENT;
    LblFeedbackEmail.Cursor := crHand;
    LblFeedbackEmail.SetBounds(ScaleX(14), ScaleY(38), ScaleX(290), ScaleY(22));
    LblFeedbackEmail.OnClick := @OpenFeedbackMail;

    BtnFeedback := TNewButton.Create(UninstConfirmForm);
    BtnFeedback.Parent := PnlFeedbackCard;
    BtnFeedback.Caption := 'Send Feedback ↗';
    BtnFeedback.Font.Name := 'Segoe UI';
    BtnFeedback.Font.Size := 8;
    BtnFeedback.Font.Style := [fsBold];
    BtnFeedback.SetBounds(ScaleX(336), ScaleY(32), ScaleX(124), ScaleY(32));
    BtnFeedback.OnClick := @OpenFeedbackMail;

    // Action Buttons
    BtnKeep := TNewButton.Create(UninstConfirmForm);
    BtnKeep.Parent := UninstConfirmForm;
    BtnKeep.Caption := 'Keep Ocal Office';
    BtnKeep.Font.Name := 'Segoe UI';
    BtnKeep.Font.Size := 9;
    BtnKeep.Font.Style := [fsBold];
    BtnKeep.ModalResult := mrCancel;
    BtnKeep.SetBounds(ScaleX(236), ScaleY(200), ScaleX(154), ScaleY(38));

    BtnUninstall := TNewButton.Create(UninstConfirmForm);
    BtnUninstall.Parent := UninstConfirmForm;
    BtnUninstall.Caption := 'Uninstall';
    BtnUninstall.Font.Name := 'Segoe UI';
    BtnUninstall.Font.Size := 9;
    BtnUninstall.ModalResult := mrYes;
    BtnUninstall.SetBounds(ScaleX(402), ScaleY(200), ScaleX(106), ScaleY(38));

    UninstConfirmForm.ActiveControl := BtnKeep;

    if UninstConfirmForm.ShowModal = mrYes then
    begin
      Exec(ExpandConstant('{uninstallexe}'), '/SILENT /NORESTART', '', SW_SHOW, ewNoWait, ErrorCode);
      Result := False;
    end
    else
      Result := False;
  finally
    UninstConfirmForm.Free;
  end;
end;

// ── Light Uninstaller GUI ───────
procedure InitializeUninstallProgressForm();
var
  LblUninstTitle, LblUninstSub: TLabel;
  UninstLogo: TBitmapImage;
  LogoPath: string;
begin
  UninstallProgressForm.Caption := 'Ocal Office Uninstaller';
  UninstallProgressForm.ClientWidth := ScaleX(560);
  UninstallProgressForm.ClientHeight := ScaleY(154);
  UninstallProgressForm.Position := poScreenCenter;
  UninstallProgressForm.Color := clWhite;
  UninstallProgressForm.Bevel.Hide;

  ApplyModernTitleBar(UninstallProgressForm.Handle);

  LogoPath := ExpandConstant('{app}\installer_logo.bmp');
  if FileExists(LogoPath) then
  begin
    UninstLogo := TBitmapImage.Create(UninstallProgressForm);
    UninstLogo.Parent := UninstallProgressForm;
    UninstLogo.SetBounds(ScaleX(32), ScaleY(28), ScaleX(48), ScaleY(48));
    UninstLogo.Stretch := True;
    UninstLogo.Bitmap.LoadFromFile(LogoPath);
  end;

  LblUninstTitle := TLabel.Create(UninstallProgressForm);
  LblUninstTitle.Parent := UninstallProgressForm;
  LblUninstTitle.Caption := 'Uninstalling Ocal Office...';
  LblUninstTitle.Font.Name := 'Segoe UI';
  LblUninstTitle.Font.Size := 16;
  LblUninstTitle.Font.Color := COLOR_TEXT;
  LblUninstTitle.Font.Style := [fsBold];
  LblUninstTitle.Left := ScaleX(96);
  LblUninstTitle.Top := ScaleY(26);

  LblUninstSub := TLabel.Create(UninstallProgressForm);
  LblUninstSub.Parent := UninstallProgressForm;
  LblUninstSub.Caption := 'Removing application files and cleaning up document associations...';
  LblUninstSub.Font.Name := 'Segoe UI';
  LblUninstSub.Font.Color := COLOR_MUTED;
  LblUninstSub.Font.Size := 9;
  LblUninstSub.Left := ScaleX(98);
  LblUninstSub.Top := ScaleY(54);

  UninstallProgressForm.ProgressBar.Parent := UninstallProgressForm;
  UninstallProgressForm.ProgressBar.SetBounds(ScaleX(32), ScaleY(92), ScaleX(496), ScaleY(8));

  UninstallProgressForm.StatusLabel.Parent := UninstallProgressForm;
  UninstallProgressForm.StatusLabel.SetBounds(ScaleX(32), ScaleY(108), ScaleX(496), ScaleY(20));
  UninstallProgressForm.StatusLabel.Font.Name := 'Segoe UI';
  UninstallProgressForm.StatusLabel.Font.Color := COLOR_MUTED;
end;

procedure CleanExplorerOpenWith(const Ext: string; const ProgId: string; const ExeName: string);
var
  SubKeyProg, SubKeyList, Mru, ValName: string;
  Names: TArrayOfString;
  I: Integer;
begin
  SubKeyProg := 'Software\Microsoft\Windows\CurrentVersion\Explorer\FileExts\' + Ext + '\OpenWithProgids';
  if RegValueExists(HKCU, SubKeyProg, ProgId) then
    RegDeleteValue(HKCU, SubKeyProg, ProgId);

  SubKeyList := 'Software\Microsoft\Windows\CurrentVersion\Explorer\FileExts\' + Ext + '\OpenWithList';
  if RegKeyExists(HKCU, SubKeyList) then
  begin
    if RegGetValueNames(HKCU, SubKeyList, Names) then
    begin
      for I := 0 to GetArrayLength(Names) - 1 do
      begin
        ValName := Names[I];
        if (ValName <> 'MRUList') then
        begin
          if RegQueryStringValue(HKCU, SubKeyList, ValName, Mru) then
          begin
            if CompareText(Mru, ExeName) = 0 then
              RegDeleteValue(HKCU, SubKeyList, ValName);
          end;
        end;
      end;
    end;
  end;
end;

procedure CurUninstallStepChanged(CurUninstallStep: TUninstallStep);
var
  AppDir1, LocalDir1: string;
begin
  if CurUninstallStep = usPostUninstall then
  begin
    AppDir1 := ExpandConstant('{userappdata}\Ocal Office');
    LocalDir1 := ExpandConstant('{localappdata}\Ocal Office');

    if DirExists(AppDir1) then DelTree(AppDir1, True, True, True);
    if DirExists(LocalDir1) then DelTree(LocalDir1, True, True, True);

    RegDeleteKeyIncludingSubkeys(HKCU, 'Software\Classes\OcalOffice.DOCX');
    RegDeleteKeyIncludingSubkeys(HKLM, 'Software\Classes\OcalOffice.DOCX');
    RegDeleteKeyIncludingSubkeys(HKCU, 'Software\Classes\OcalOffice.XLSX');
    RegDeleteKeyIncludingSubkeys(HKLM, 'Software\Classes\OcalOffice.XLSX');
    RegDeleteKeyIncludingSubkeys(HKCU, 'Software\Classes\OcalOffice.PPTX');
    RegDeleteKeyIncludingSubkeys(HKLM, 'Software\Classes\OcalOffice.PPTX');
    RegDeleteKeyIncludingSubkeys(HKCU, 'Software\Classes\OcalOffice.MD');
    RegDeleteKeyIncludingSubkeys(HKLM, 'Software\Classes\OcalOffice.MD');
    RegDeleteKeyIncludingSubkeys(HKCU, 'Software\Classes\OcalOffice.TXT');
    RegDeleteKeyIncludingSubkeys(HKLM, 'Software\Classes\OcalOffice.TXT');
    RegDeleteKeyIncludingSubkeys(HKCU, 'Software\Classes\OcalOffice.JSON');
    RegDeleteKeyIncludingSubkeys(HKLM, 'Software\Classes\OcalOffice.JSON');
    RegDeleteKeyIncludingSubkeys(HKCU, 'Software\Classes\OcalOffice.HTML');
    RegDeleteKeyIncludingSubkeys(HKLM, 'Software\Classes\OcalOffice.HTML');
    RegDeleteKeyIncludingSubkeys(HKCU, 'Software\Classes\OcalOffice.PDF');
    RegDeleteKeyIncludingSubkeys(HKLM, 'Software\Classes\OcalOffice.PDF');

    RegDeleteKeyIncludingSubkeys(HKCU, 'Software\Classes\Applications\Ocal Office.exe');
    RegDeleteKeyIncludingSubkeys(HKCU, 'Software\Classes\AppUserModelId\com.ocal.office');
    RegDeleteKeyIncludingSubkeys(HKCU, 'Software\OcalOffice');
    RegDeleteKeyIncludingSubkeys(HKLM, 'Software\OcalOffice');

    CleanExplorerOpenWith('.docx', 'OcalOffice.DOCX', 'Ocal Office.exe');
    CleanExplorerOpenWith('.doc',  'OcalOffice.DOCX', 'Ocal Office.exe');
    CleanExplorerOpenWith('.xlsx', 'OcalOffice.XLSX', 'Ocal Office.exe');
    CleanExplorerOpenWith('.xls',  'OcalOffice.XLSX', 'Ocal Office.exe');
    CleanExplorerOpenWith('.csv',  'OcalOffice.XLSX', 'Ocal Office.exe');
    CleanExplorerOpenWith('.pptx', 'OcalOffice.PPTX', 'Ocal Office.exe');
    CleanExplorerOpenWith('.ppt',  'OcalOffice.PPTX', 'Ocal Office.exe');
    CleanExplorerOpenWith('.md',   'OcalOffice.MD',   'Ocal Office.exe');
    CleanExplorerOpenWith('.txt',  'OcalOffice.TXT',  'Ocal Office.exe');
    CleanExplorerOpenWith('.log',  'OcalOffice.TXT',  'Ocal Office.exe');
    CleanExplorerOpenWith('.json', 'OcalOffice.JSON', 'Ocal Office.exe');
    CleanExplorerOpenWith('.html', 'OcalOffice.HTML', 'Ocal Office.exe');
    CleanExplorerOpenWith('.pdf',  'OcalOffice.PDF',  'Ocal Office.exe');

    SHChangeNotify(SHCNE_ASSOCCHANGED, SHCNF_FLUSH, 0, 0);
  end;
end;
