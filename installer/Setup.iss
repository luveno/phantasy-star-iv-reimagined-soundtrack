#define MyAppName "Phantasy Star IV Reimagined Soundtrack"
#define MyAppVersion "0.1.0"
#define MyAppPublisher "Independent Fan Project"
#define MyAppId "{{9B3F9ED8-6F8C-4C43-A3D8-8C835B4A4D3F}}"

[Setup]
AppId={#MyAppId}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
DefaultDirName={userdocs}\PS IV Reimagined Soundtrack
DefaultGroupName=PS IV Reimagined Soundtrack
DisableWelcomePage=yes
DisableDirPage=yes
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
Uninstallable=yes
WizardStyle=modern
Compression=lzma2
SolidCompression=no
OutputDir=Output
OutputBaseFilename=PSIV-Reimagined-Soundtrack-Setup
SetupLogging=yes
UninstallDisplayName={#MyAppName}
SetupIconFile=Assets\PSIV.ico
UninstallDisplayIcon={app}\PSIV.ico

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "startmenu"; Description: "Create a Start Menu shortcut"; GroupDescription: "Additional shortcuts:"; Flags: checkedonce
Name: "desktopicon"; Description: "Create a Desktop shortcut"; GroupDescription: "Additional shortcuts:"; Flags: unchecked

[Dirs]
Name: "{app}\data"
Name: "{app}\RetroArch\cores"
Name: "{app}\RetroArch\config"
Name: "{app}\Licenses\FLIPS"
Name: "{app}\Licenses\GenesisPlusGX"
Name: "{app}\Licenses\RetroArch"

[Files]
; Installer background music, extracted temporarily for playback.
Source: "Payload\Audio\psiv-22 - PS1 Dungeon Arrange 1.wav"; Flags: dontcopy

; RetroArch portable payload. The payload README is excluded from the installed files.
Source: "Payload\RetroArchPortable\*"; DestDir: "{app}\RetroArch"; Flags: ignoreversion recursesubdirs createallsubdirs skipifsourcedoesntexist; Excludes: "README-ADD-RETROARCH-PORTABLE-FILES-HERE.txt,*.placeholder,retroarch-LICENSE.txt,retroarch-SOURCE.txt"
Source: "Payload\RetroArchPortable\retroarch-LICENSE.txt"; DestDir: "{app}\Licenses\RetroArch"; Excludes: "README-ADD-RETROARCH-PORTABLE-FILES-HERE.txt,*.placeholder"
Source: "Payload\RetroArchPortable\retroarch-SOURCE.txt"; DestDir: "{app}\Licenses\RetroArch"; Excludes: "README-ADD-RETROARCH-PORTABLE-FILES-HERE.txt,*.placeholder"


; Genesis Plus GX files, placed at the paths used by this project.
Source: "Payload\GenesisPlusGX\genesis_plus_gx_libretro.dll"; DestDir: "{app}\RetroArch\cores"; Flags: ignoreversion skipifsourcedoesntexist
Source: "Payload\GenesisPlusGX\genesis_plus_gx-LICENSE.txt"; DestDir: "{app}\RetroArch\cores"; Flags: ignoreversion
Source: "Payload\GenesisPlusGX\genesis_plus_gx-SOURCE.txt"; DestDir: "{app}\RetroArch\cores"; Flags: ignoreversion
Source: "Payload\GenesisPlusGX\genesis_plus_gx-LICENSE.txt"; DestDir: "{app}\Licenses\GenesisPlusGX"; Flags: ignoreversion
Source: "Payload\GenesisPlusGX\genesis_plus_gx-SOURCE.txt"; DestDir: "{app}\Licenses\GenesisPlusGX"; Flags: ignoreversion
Source: "Payload\GenesisPlusGX\Genesis Plus GX.opt"; DestDir: "{app}\RetroArch\config\Genesis Plus GX"; Flags: ignoreversion skipifsourcedoesntexist

; Optional corresponding source archive for the exact Genesis Plus GX revision.
;Source: "Payload\GenesisPlusGX\Source\genesis-plus-gx-wide-b7d3142-source.zip"; DestDir: "{app}\Licenses\GenesisPlusGX\Source"; DestName: "genesis-plus-gx-wide-b7d3142-source.zip"; Flags: ignoreversion skipifsourcedoesntexist

; User-project soundtrack payload. The ROM and BPS are never embedded in this installer.
;Source: "Payload\Audio\psiv.cue"; DestDir: "{app}\data"; Flags: ignoreversion skipifsourcedoesntexist
;Source: "Payload\Audio\*.wav"; DestDir: "{app}\data"; Flags: ignoreversion skipifsourcedoesntexist
Source: "Payload\Audio\*.*"; DestDir: "{app}\data"; Flags: ignoreversion skipifsourcedoesntexist

Source: "Assets\PSIV.ico"; DestDir: "{app}"; DestName: "PSIV.ico"; Flags: ignoreversion

Source: "Payload\Audio\Listen to PS IV Reimagined Soundtrack.m3u"; DestDir: "{app}"; Flags: ignoreversion

; FLIPS is extracted to the temporary directory only, used to apply the user-supplied
; BPS, and is not copied into the installed RetroArch tree.
#if FileExists("Tools\flips.exe")
Source: "Tools\flips.exe"; DestDir: "{tmp}"; Flags: dontcopy
#endif

; FLIPS license and provenance remain with the installed package.
Source: "Tools\GPL-3.0.txt"; DestDir: "{app}\Licenses\FLIPS"; DestName: "COPYING.txt"; Flags: ignoreversion
Source: "Tools\FLIPS-SOURCE-INFO.txt"; DestDir: "{app}\Licenses\FLIPS"; DestName: "SOURCE.txt"; Flags: ignoreversion
#if FileExists("Tools\flips-v198-source.zip")
Source: "Tools\flips-v198-source.zip"; DestDir: "{app}\Licenses\FLIPS"; Flags: ignoreversion
#endif

[Icons]
;Name: "{userprograms}\PS IV Reimagined Soundtrack"; Filename: "{app}\RetroArch\retroarch.exe"; Parameters: "-L ""cores\genesis_plus_gx_libretro.dll"" ""{app}\data\psiv.md"""; WorkingDir: "{app}\RetroArch"; Tasks: startmenu; Check: IsRetroArchFilesPresent
;Name: "{userdesktop}\PS IV Reimagined Soundtrack"; Filename: "{app}\RetroArch\retroarch.exe"; Parameters: "-L ""cores\genesis_plus_gx_libretro.dll"" ""{app}\data\psiv.md"""; WorkingDir: "{app}\RetroArch"; Tasks: desktopicon; Check: IsRetroArchFilesPresent
;Name: "{userprograms}\PS IV Reimagined Soundtrack"; Filename: "{app}\RetroArch\retroarch.exe"; Parameters: "-L ""cores\genesis_plus_gx_libretro.dll"" ""{app}\data\psiv.md"""; WorkingDir: "{app}\RetroArch"; IconFilename: "{app}\PSIV.ico"; Tasks: startmenu; Check: IsRetroArchFilesPresent

Name: "{userdesktop}\Play PS IV with Reimagined Soundtrack"; Filename: "{app}\RetroArch\retroarch.exe"; Parameters: "-L ""cores\genesis_plus_gx_libretro.dll"" ""{app}\data\psiv.md"""; WorkingDir: "{app}\RetroArch"; IconFilename: "{app}\PSIV.ico"; Tasks: desktopicon; Check: IsRetroArchFilesPresent
Name: "{userdesktop}\Listen to the PS IV Reimagined Soundtrack"; Filename: "{app}\Listen to PS IV Reimagined Soundtrack.m3u"; WorkingDir: "{app}"; IconFilename: "{app}\PSIV.ico"; Tasks: desktopicon; Check: IsRetroArchFilesPresent

Name: "{group}\Play Phantasy Star IV with Reimagined Soundtrack"; Filename: "{app}\RetroArch\retroarch.exe"; Parameters: "-L ""cores\genesis_plus_gx_libretro.dll"" ""{app}\data\psiv.md"""; WorkingDir: "{app}\RetroArch"; IconFilename: "{app}\PSIV.ico"; Tasks: startmenu; Check: IsRetroArchFilesPresent

Name: "{group}\Listen to the Phantasy Star IV Reimagined Soundtrack"; Filename: "{app}\Listen to PS IV Reimagined Soundtrack.m3u"; WorkingDir: "{app}"; IconFilename: "{app}\PSIV.ico"; Tasks: startmenu

Name: "{app}\Play Phantasy Star IV with Reimagined Soundtrack"; Filename: "{app}\RetroArch\retroarch.exe"; Parameters: "-L ""cores\genesis_plus_gx_libretro.dll"" ""{app}\data\psiv.md"""; WorkingDir: "{app}\RetroArch"; IconFilename: "{app}\PSIV.ico"; Check: IsRetroArchFilesPresent

[Run]
Filename: "{app}\RetroArch\retroarch.exe"; Parameters: "-L ""cores\genesis_plus_gx_libretro.dll"" ""{app}\data\psiv.md"""; WorkingDir: "{app}\RetroArch"; Description: "Launch RetroArch and start Phantasy Star IV Reimagined Soundtrack"; Flags: postinstall nowait skipifsilent; Check: IsRetroArchReady

[UninstallDelete]
Type: files; Name: "{app}\data\psiv.md"

[Code]
var
  ProjectPage: TWizardPage;
  CopyrightPage: TWizardPage;
  ThirdPartyPage: TWizardPage;
  UsagePage: TWizardPage;
  RomPage: TInputFileWizardPage;
  BpsPage: TInputFileWizardPage;
  DirectoryPage: TInputDirWizardPage;
  PatchProgressPage: TOutputMarqueeProgressWizardPage;

  UsagePolicyCheckBox: TNewCheckBox;
  SelectedRomPath: String;
  SelectedBpsPath: String;
  SelectedInstallDir: String;
  TemporaryPatchedRomPath: String;

  MusicButton: TNewButton;
  InstallerMusicEnabled: Boolean;
  InstallerMusicPath: String;
  
  ForumButton: TNewButton;

function PlaySoundFile(pszSound: String; hmod: Integer;
  fdwSound: Cardinal): Boolean;
  external 'PlaySoundW@winmm.dll stdcall';

function StopPlaySound(pszSound: Integer; hmod: Integer;
  fdwSound: Cardinal): Boolean;
  external 'PlaySoundW@winmm.dll stdcall';

procedure OpenExternalLink(Sender: TObject; const Link: String; LinkType: TSysLinkType);
var
  ErrorCode: Integer;
begin
  if LinkType = sltURL then
    ShellExec('', Link, '', '', SW_SHOWNORMAL, ewNoWait, ErrorCode);
end;

procedure OpenForumButtonClick(Sender: TObject);
var
  ErrorCode: Integer;
begin
  ShellExec('', 'https://www.zeldix.net/t2981-phantasy-star-iv-md', '', '', SW_SHOWNORMAL, ewNoWait, ErrorCode);
end;

procedure AddReadOnlyMemo(Page: TWizardPage; const MemoText: String; BottomMargin: Integer);
var
  Memo: TNewMemo;
begin
  Memo := TNewMemo.Create(Page);
  Memo.Parent := Page.Surface;
  Memo.Left := 0;
  Memo.Top := 0;
  Memo.Width := Page.SurfaceWidth;
  Memo.Height := Page.SurfaceHeight - ScaleY(BottomMargin);
  Memo.Anchors := [akLeft, akTop, akRight, akBottom];
  Memo.ReadOnly := True;
  Memo.ScrollBars := ssVertical;
  Memo.WordWrap := True;
  Memo.Lines.Text := MemoText;
end;

procedure AddStageIndicator(Page: TWizardPage; StageNumber: Integer; const StageName: String);
var
  StageLabel: TNewStaticText;
  StageBar: TNewProgressBar;
begin
  StageLabel := TNewStaticText.Create(Page);
  StageLabel.Parent := Page.Surface;
  StageLabel.Left := 0;
  StageLabel.Top := Page.SurfaceHeight - ScaleY(30);
  StageLabel.Width := Page.SurfaceWidth;
  StageLabel.Height := ScaleY(16);
  StageLabel.Anchors := [akLeft, akRight, akBottom];
  StageLabel.AutoSize := False;
  StageLabel.WordWrap := False;
  StageLabel.Caption := 'STEP ' + IntToStr(StageNumber) + ' OF 10  |  ' + StageName;

  StageBar := TNewProgressBar.Create(Page);
  StageBar.Parent := Page.Surface;
  StageBar.Left := 0;
  StageBar.Top := Page.SurfaceHeight - ScaleY(8);
  StageBar.Width := Page.SurfaceWidth;
  StageBar.Height := ScaleY(6);
  StageBar.Anchors := [akLeft, akRight, akBottom];
  StageBar.Min := 0;
  StageBar.Max := 10;
  StageBar.Position := StageNumber;
end;

procedure AddProjectLink(Page: TWizardPage; const CaptionText, URL: String; TopOffset: Integer);
var
  LinkLabel: TNewLinkLabel;
begin
  LinkLabel := TNewLinkLabel.Create(Page);
  LinkLabel.Parent := Page.Surface;
  LinkLabel.Left := 0;
  LinkLabel.Top := Page.SurfaceHeight - ScaleY(TopOffset);
  LinkLabel.Width := Page.SurfaceWidth;
  LinkLabel.Height := ScaleY(18);
  LinkLabel.AutoSize := False;
  LinkLabel.UseVisualStyle := True;
  LinkLabel.Caption := '<a href="' + URL + '">' + CaptionText + '</a>';
  LinkLabel.OnLinkClick := @OpenExternalLink;
end;

function ApplySelectedBPS: Boolean;
var
  FlipsPath: String;
  OutputDirectory: String;
  Parameters: String;
  ExitCode: Integer;
  ErrorMessage: String;
begin
  Result := False;
  ErrorMessage := '';
  ExitCode := -1;

  OutputDirectory := ExpandConstant('{tmp}\PSIV-Reimagined-Soundtrack');
  if not ForceDirectories(OutputDirectory) then
  begin
    MsgBox('The installer could not create its temporary patching folder. Please check your temporary-folder permissions and try again.', mbError, MB_OK);
    exit;
  end;

  TemporaryPatchedRomPath := OutputDirectory + '\psiv.md';
  if FileExists(TemporaryPatchedRomPath) then
    DeleteFile(TemporaryPatchedRomPath);

#if FileExists("Tools\flips.exe")
  PatchProgressPage.SetText(
    'STEP 8 OF 10: APPLYING THE BPS PATCH',
    'FLIPS is validating the source ROM checksum and applying the patch. No percentage is available for this operation.');
  PatchProgressPage.Show;
  PatchProgressPage.Animate;
  try
    ExtractTemporaryFile('flips.exe');
    FlipsPath := ExpandConstant('{tmp}\flips.exe');
    Parameters := '--apply "' + SelectedBpsPath + '" "' + SelectedRomPath + '" "' + TemporaryPatchedRomPath + '"';

    if not Exec(FlipsPath, Parameters, OutputDirectory, SW_HIDE, ewWaitUntilTerminated, ExitCode) then
      ErrorMessage := 'The FLIPS patching tool could not be started. Please check that Tools\flips.exe is the official Windows v198 build, then rebuild the installer.'
    else if (ExitCode <> 0) or (not FileExists(TemporaryPatchedRomPath)) then
      ErrorMessage := 'FLIPS could not apply the selected BPS patch to the selected ROM.' + #13#10 + #13#10 +
        'The source ROM may not match the checksum embedded in the BPS patch, or the BPS file may be damaged. FLIPS checksum verification remains enabled. The installer does not bypass this check.' + #13#10 + #13#10 +
        'Please verify that you selected the required North American (USA) ROM and the correct BPS patch downloaded from willtfsan''s forum thread.' + #13#10 + #13#10 +
        'FLIPS exit code: ' + IntToStr(ExitCode)
    else
      Result := True;
  finally
    PatchProgressPage.Hide;
  end;

  if not Result then
    MsgBox(ErrorMessage, mbError, MB_OK);
#else
  ErrorMessage := 'The FLIPS executable is not present in this project.' + #13#10 + #13#10 +
    'Download the official FLIPS v198 Windows build, place it in Tools\flips.exe, and rebuild the installer. The installer cannot apply a BPS patch without FLIPS.';
  MsgBox(ErrorMessage, mbError, MB_OK);
#endif
end;

function IsRetroArchFilesPresent: Boolean;
begin
  Result :=
    FileExists(ExpandConstant('{app}\RetroArch\retroarch.exe')) and
    FileExists(ExpandConstant('{app}\RetroArch\cores\genesis_plus_gx_libretro.dll'));
end;

function IsRetroArchReady: Boolean;
begin
  Result :=
    IsRetroArchFilesPresent and
    FileExists(ExpandConstant('{app}\data\psiv.md'));
end;

procedure StopInstallerMusic;
begin
  StopPlaySound(0, 0, 0);
end;

procedure StartInstallerMusic;
begin
  if not PlaySoundFile(
    InstallerMusicPath,
    0,
    $00020000 or $00000001 or $00000008 or $00000002
  ) then
  begin
    InstallerMusicEnabled := False;
    MusicButton.Caption := 'Music Unavailable';
    MusicButton.Enabled := False;
  end;
end;

procedure MusicButtonClick(Sender: TObject);
begin
  InstallerMusicEnabled := not InstallerMusicEnabled;

  if InstallerMusicEnabled then
  begin
    StartInstallerMusic;
    if InstallerMusicEnabled then
      MusicButton.Caption := 'Mute Music';
  end
  else
  begin
    StopInstallerMusic;
    MusicButton.Caption := 'Play Music';
  end;
end;

procedure InitializeWizard;
var
  ProjectText: String;
  CopyrightText: String;
  ThirdPartyText: String;
  UsageText: String;
begin
  { Page 1: Project Notice }
  ProjectPage := CreateCustomPage(wpWelcome,
    'Project Notice',
    'About this project and the rights associated with the original game and music.');

  ProjectText :=
    'IMPORTANT: NO ROM IS INCLUDED' + #13#10 + #13#10 +
    'This package does not include a game ROM.' + #13#10 + #13#10 +
    'You must provide your own legally obtained copy of Phantasy Star IV for the Sega Mega Drive / Genesis.' + #13#10 + #13#10 +
    'ABOUT THIS PROJECT' + #13#10 + #13#10 +
    'Phantasy Star IV Reimagined Soundtrack is an independent, non-commercial fan project created out of appreciation for SEGA''s classic game and its music.' + #13#10 + #13#10 +
    'This project is not affiliated with, endorsed by, or sponsored by SEGA or any other copyright holder. All rights to Phantasy Star IV, its original content, characters, trademarks, and other related intellectual property remain with their respective owners.' + #13#10 + #13#10 +
    'This package is provided free of charge and is intended exclusively for non-commercial fan purposes.' + #13#10 + #13#10 +
    {'We encourage all fans to enjoy Phantasy Star IV through official products such as SEGA Genesis™ – Nintendo Switch Online collection, the original soundtrack in the Phantasy Star First Series Complete album, and the double LP edition of Phantasy Star IV (Original Soundtrack). Official release links are provided below.' + #13#10 + #13#10 +}
    'We encourage all fans to enjoy Phantasy Star IV through official products such as SEGA Genesis™ – Nintendo Switch Online collection, the original soundtrack in the Phantasy Star First Series Complete album, and the double LP edition of Phantasy Star IV (Original Soundtrack).' + #13#10 + #13#10 +
    'Supporting official releases is a wonderful way to show appreciation for the original creators and help keep these classic works alive.' + #13#10 + #13#10 +
    'RIGHTS HOLDER CONTACT' + #13#10 +
    'If you are a rights holder and would like any content removed, please contact us at luveno@protonmail.com.';

  AddReadOnlyMemo(ProjectPage, ProjectText, 42);
  {AddProjectLink(ProjectPage, 'SEGA Genesis™ – Nintendo Switch Online',
    'https://www.nintendo.com/store/products/sega-genesis-nintendo-switch-online-switch/', 108);
  AddProjectLink(ProjectPage, 'Phantasy Star First Series Complete',
    'https://store.kadokawa.co.jp/shop/g/g4571164389585/', 88);
  AddProjectLink(ProjectPage, 'Phantasy Star IV (Original Soundtrack), double LP edition',
    'https://blackscreenrecords.com/collections/game-soundtracks/products/phantasy-star-iv', 68);}
  AddStageIndicator(ProjectPage, 1, 'Project Notice');

  { Page 2: Game, Music and Copyright Acknowledgments }
  CopyrightPage := CreateCustomPage(ProjectPage.ID,
    'Game, Music and Copyright Acknowledgments',
    'Acknowledgment of the original game, its composers, and the fan-made arrangements.');

  CopyrightText :=
    'PHANTASY STAR IV' + #13#10 + #13#10 +
    'Phantasy Star IV: The End of the Millennium is a game originally developed and published by SEGA.' + #13#10 + #13#10 +
    'We expressly acknowledge SEGA''s copyright and intellectual property rights in Phantasy Star IV, including its original game content, characters, artwork, names, and associated trademarks.' + #13#10 + #13#10 +
    'ORIGINAL MUSIC' + #13#10 + #13#10 +
    'We gratefully acknowledge the original music composed by Izuho Takeuchi and Masaki Nakagaki.' + #13#10 + #13#10 +
    'The original musical compositions and all associated rights remain with their respective copyright holders.' + #13#10 + #13#10 +
    'FAN-MADE MUSIC ARRANGEMENTS' + #13#10 + #13#10 +
    'The soundtrack recordings included in this package consist of custom fan-made cover arrangements created by contributors to the Phantasy Star IV Reimagined Soundtrack project.' + #13#10 + #13#10 +
    'These recordings are unofficial, are not original SEGA recordings, and have no commercial purpose.' + #13#10 + #13#10 +
    'The project makes no claim of ownership over the original musical compositions and the underlying intellectual property of Phantasy Star IV.' + #13#10 + #13#10 +
    'This work is shared solely as a non-commercial tribute to the original game, its music, and the people who created it.';

  AddReadOnlyMemo(CopyrightPage, CopyrightText, 42);
  AddStageIndicator(CopyrightPage, 2, 'Game, Music and Copyright Acknowledgments');

  { Page 3: Third-Party Software and Acknowledgments }
  ThirdPartyPage := CreateCustomPage(CopyrightPage.ID,
    'Third-Party Software and Acknowledgments',
    'Software included in or used by this package.');

  ThirdPartyText :=
    'This package incorporates software developed and maintained by independent third-party contributors, including:' + #13#10 + #13#10 +
    '- RetroArch.' + #13#10 +
    '- Genesis Plus GX.' + #13#10 +
    '- Floating IPS (FLIPS).' + #13#10 +
    '- Inno Setup.' + #13#10 + #13#10 +
    'All third-party software remains the property of its respective copyright holders and is distributed under its applicable license terms.' + #13#10 + #13#10 +
    'Complete copyright notices, applicable license texts, and information about source-code availability are provided.' + #13#10 + #13#10 +
    'This fan-made, non-commercial project is not affiliated with, endorsed by, or sponsored by the developers or copyright holders of the software listed above.';

  AddReadOnlyMemo(ThirdPartyPage, ThirdPartyText, 42);
  AddStageIndicator(ThirdPartyPage, 3, 'Third-Party Software and Acknowledgments');

  { Page 4: Usage Policy }
  UsagePage := CreateCustomPage(ThirdPartyPage.ID,
    'Usage Policy',
    'Please review the permitted personal use and restrictions on reuse of the project materials.');

  UsageText :=
    'PERSONAL USE' + #13#10 + #13#10 +
    'The soundtrack is intended to be enjoyed by fans both during Phantasy Star IV gameplay and as a standalone listening experience.' + #13#10 + #13#10 +
    'USE IN OTHER PROJECTS' + #13#10 + #13#10 +
    'Anyone wishing to incorporate individual tracks or the complete soundtrack into another project, including non-commercial fan projects, soundtrack compilations, ROM hacks, decompilation or recompilation projects, mods, or other derivative works, must contact the project team and obtain prior written permission.' + #13#10 + #13#10 +
    'Any permission granted by the project team is limited to the rights it actually controls and does not replace any authorization required from original rights holders.' + #13#10 + #13#10 +
    'To request permission to use materials contributed by this project, please contact us at luveno@protonmail.com.' + #13#10 + #13#10 +
    'COMMERCIAL USE PROHIBITED' + #13#10 + #13#10 +
    'Commercial use of the materials contributed by the Phantasy Star IV Reimagined Soundtrack project is strictly prohibited. The project team does not grant any commercial license or authorization for such use.';

  AddReadOnlyMemo(UsagePage, UsageText, 66);

  UsagePolicyCheckBox := TNewCheckBox.Create(UsagePage);
  UsagePolicyCheckBox.Parent := UsagePage.Surface;
  UsagePolicyCheckBox.Left := 0;
  UsagePolicyCheckBox.Top := UsagePage.SurfaceHeight - ScaleY(54);
  UsagePolicyCheckBox.Width := UsagePage.SurfaceWidth;
  UsagePolicyCheckBox.Height := ScaleY(20);
  UsagePolicyCheckBox.Anchors := [akLeft, akRight, akBottom];
  UsagePolicyCheckBox.Caption := 'I have read and agree to the Usage Policy above.';
  UsagePolicyCheckBox.Checked := False;

  AddStageIndicator(UsagePage, 4, 'Usage Policy');

  { Page 5: Select the required ROM. FLIPS performs the BPS checksum validation. }
  RomPage := CreateInputFilePage(UsagePage.ID,
    'Select Your Legally Obtained ROM',
    'Choose the North American (USA) release of Phantasy Star IV for the Sega Mega Drive / Genesis.',
    'Required version: North American (USA). The expected CRC32 is FE236442 and will be verified.' + #13#10 + #13#10 +    
    'NO ROM IS INCLUDED. Please select your own legally obtained ROM file.');
  RomPage.Add('Phantasy Star IV USA ROM file:',
    'Genesis ROM files (*.bin;*.md;*.gen;*.smd)|*.bin;*.md;*.gen;*.smd|All files (*.*)|*.*', '');
  AddStageIndicator(RomPage, 5, 'ROM Selection');

  { Page 6: Select the BPS patch and provide the contributor acknowledgment. }
  BpsPage := CreateInputFilePage(RomPage.ID,
    'Select the BPS Patch file',
    'Choose the BPS patch file you obtained from willtfsan''s forum thread.',
    'The BPS patch file is not included in this package. We are deeply grateful to willtfsan for creating and sharing the patch and for his contributions to the Phantasy Star IV MD+ community.' + #13#10 + #13#10 +
    'To use this project''s custom soundtrack, the BPS patch file is the only additional file you need.' + #13#10 + #13#10 +
    'willtfsan has also compiled a soundtrack from various sources, which you may also wish to explore. ' + #13#10 + #13#10 +
    'You can visit the zeldix.net forum thread and download the BPS Patch file by clicking the button below.');
  BpsPage.Add('BPS patch file:',
    'BPS patch files (*.bps)|*.bps|All files (*.*)|*.*', '.bps');

  ForumButton := TNewButton.Create(BpsPage);
  ForumButton.Parent := BpsPage.Surface;
  ForumButton.Left := 0;
  ForumButton.Top := BpsPage.SurfaceHeight - ScaleY(60);
  ForumButton.Width := BpsPage.SurfaceWidth;
  ForumButton.Height := ScaleY(22);
  ForumButton.Anchors := [akLeft, akRight, akBottom];
  ForumButton.Caption := 'Open willtfsan''s Phantasy Star IV MD+ forum thread';
  ForumButton.OnClick := @OpenForumButtonClick;
  AddStageIndicator(BpsPage, 6, 'BPS Patch Selection');

  { Page 7: Installation folder. The built-in directory page is disabled so that
    the requested ROM and BPS pages remain pages 5 and 6. }
  DirectoryPage := CreateInputDirPage(BpsPage.ID,
    'Choose Installation Location',
    'Where should the environment be installed?',
    'Choose the destination folder for RetroArch, the Genesis Plus GX core, and the soundtrack files. You can keep the suggested folder or select another location.',
    False, SetupMessage(msgNewFolderName));
  DirectoryPage.Add('Installation folder:');
  DirectoryPage.Values[0] := WizardForm.DirEdit.Text;
  AddStageIndicator(DirectoryPage, 7, 'Installation Folder');

  PatchProgressPage := CreateOutputMarqueeProgressPage(
    'Applying the BPS Patch',
    'FLIPS is validating the source ROM and applying the patch.');

  TemporaryPatchedRomPath := ExpandConstant('{tmp}\PSIV-Reimagined-Soundtrack\psiv.md');

  { Extract installer music to the temporary directory. Keep the existing music
    behavior and persistent Mute/Play Music control. }
  InstallerMusicPath := ExpandConstant('{tmp}\psiv-22 - PS1 Dungeon Arrange 1.wav');
  ExtractTemporaryFile('psiv-22 - PS1 Dungeon Arrange 1.wav');

  InstallerMusicEnabled := True;
  MusicButton := TNewButton.Create(WizardForm);
  MusicButton.Parent := WizardForm;
  MusicButton.Left := ScaleX(8);
  MusicButton.Top := WizardForm.CancelButton.Top;
  MusicButton.Width := ScaleX(110);
  MusicButton.Height := WizardForm.CancelButton.Height;
  MusicButton.Anchors := [akLeft, akBottom];
  MusicButton.Caption := 'Mute Music';
  MusicButton.OnClick := @MusicButtonClick;

  StartInstallerMusic;
end;

function NextButtonClick(CurPageID: Integer): Boolean;
begin
  Result := True;

  if CurPageID = UsagePage.ID then
  begin
    if (not WizardSilent) and (not UsagePolicyCheckBox.Checked) then
    begin
      MsgBox('Please confirm that you have read and agree to the Usage Policy before continuing.', mbError, MB_OK);
      Result := False;
      exit;
    end;
  end;

  if CurPageID = RomPage.ID then
  begin
    SelectedRomPath := RomPage.Values[0];
    if (SelectedRomPath = '') or (not FileExists(SelectedRomPath)) then
    begin
      MsgBox('Please select an existing North American (USA) Phantasy Star IV ROM file before continuing.', mbError, MB_OK);
      Result := False;
      exit;
    end;
  end;

  if CurPageID = BpsPage.ID then
  begin
    SelectedBpsPath := BpsPage.Values[0];
    if (SelectedBpsPath = '') or (not FileExists(SelectedBpsPath)) then
    begin
      MsgBox('Please select the BPS patch file before continuing.', mbError, MB_OK);
      Result := False;
      exit;
    end;

    if Lowercase(ExtractFileExt(SelectedBpsPath)) <> '.bps' then
    begin
      MsgBox('The selected file does not have a .bps extension. Please select the BPS patch obtained from willtfsan''s forum thread.', mbError, MB_OK);
      Result := False;
      exit;
    end;
  end;

  if CurPageID = DirectoryPage.ID then
  begin
    SelectedInstallDir := DirectoryPage.Values[0];
    if SelectedInstallDir = '' then
    begin
      MsgBox('Please select an installation folder before continuing.', mbError, MB_OK);
      Result := False;
      exit;
    end;

    { Copy the custom page value back to Inno Setup's standard destination field, so app shortcuts, uninstall data, and /DIR behavior use the chosen path. }
    WizardForm.DirEdit.Text := SelectedInstallDir;

    if not ApplySelectedBPS then
    begin
      Result := False;
      exit;
    end;
  end;
end;

procedure CurPageChanged(CurPageID: Integer);
begin
  if CurPageID = wpInstalling then
  begin
    WizardForm.PageNameLabel.Caption := 'Installing Components';
    WizardForm.PageDescriptionLabel.Caption := 'STEP 9 OF 10  |  Installing RetroArch, Genesis Plus GX, and the soundtrack files.';
  end
  else if CurPageID = wpFinished then
  begin
    WizardForm.PageNameLabel.Caption := 'Installation Complete';
    WizardForm.PageDescriptionLabel.Caption := 'STEP 10 OF 10  |  The installation has completed.';
  end;
end;

procedure CurStepChanged(CurStep: TSetupStep);
var
  InstalledRomPath: String;
begin
  if CurStep = ssPostInstall then
  begin
    InstalledRomPath := ExpandConstant('{app}\data\psiv.md');
    if not FileCopy(TemporaryPatchedRomPath, InstalledRomPath, False) then
      RaiseException('The BPS patch was applied, but the installer could not copy the patched ROM into the installation data folder. Please check the destination folder permissions and run Setup again.');
    DeleteFile(TemporaryPatchedRomPath);
    MsgBox(
      'WARNING' + #13#10 + #13#10 +
      'Do not update the Genesis Plus GX core, as doing so may break audio playback.' + #13#10 + #13#10 +
      'DEFAULT CONTROLS (YOU CAN CHANGE THESE IF YOU WANT OR CONFIGURE A GAMEPAD)' + #13#10 + #13#10 +
      'The keyboard arrow keys are mapped to the directional pad, while the A, S, D and ENTER keys are mapped to the Mega Drive / Genesis controller buttons A, B, C and Start respectively.',
      mbInformation, MB_OK);
  end;
end;

procedure DeinitializeSetup;
begin
  StopInstallerMusic;
end;
