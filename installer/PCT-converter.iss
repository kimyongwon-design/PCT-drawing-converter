; PCT 도면 변환 프로그램 - Inno Setup 스크립트
#ifndef AppVersion
  #define AppVersion "1.0.0"
#endif

[Setup]
AppId={{6B1F6C0E-4D0A-4E5B-9C57-0C7D0C0A1E01}
AppName=PCT 도면 변환기
AppVersion={#AppVersion}
AppPublisher=PCT
DefaultDirName={autopf}\PCT도면변환기
DefaultGroupName=PCT 도면 변환기
UninstallDisplayIcon={app}\PCT-converter.exe
OutputDir=..\dist
OutputBaseFilename=PCT-converter-setup
Compression=lzma2
SolidCompression=yes
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog
WizardStyle=modern

[Tasks]
Name: "desktopicon"; Description: "바탕화면에 바로가기 만들기"; GroupDescription: "추가 작업:"

[Files]
Source: "..\dist\PCT-converter.exe"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{group}\PCT 도면 변환기"; Filename: "{app}\PCT-converter.exe"
Name: "{group}\제거"; Filename: "{uninstallexe}"
Name: "{autodesktop}\PCT 도면 변환기"; Filename: "{app}\PCT-converter.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\PCT-converter.exe"; Description: "PCT 도면 변환기 실행"; Flags: nowait postinstall skipifsilent
