; UXPlay Receiver Traditional Chinese messages for Inno Setup 6.
; Based on the public Inno Setup language-file format.

[LangOptions]
LanguageName=繁體中文
LanguageID=$0404
LanguageCodePage=950
DialogFontName=Microsoft JhengHei UI
DialogFontSize=9
WelcomeFontName=Microsoft JhengHei UI
WelcomeFontSize=12

[Messages]
SetupAppTitle=安裝程式
SetupWindowTitle=%1 安裝程式
UninstallAppTitle=解除安裝
UninstallAppFullTitle=解除安裝 %1

InformationTitle=資訊
ConfirmTitle=確認
ErrorTitle=錯誤

SetupLdrStartupMessage=即將安裝 %1。是否繼續？
LdrCannotCreateTemp=無法建立暫存檔案。安裝程式將結束
LdrCannotExecTemp=無法執行暫存檔案。安裝程式將結束
HelpTextNote=

LastErrorMessage=%1.%n%n錯誤 %2: %3
SetupFileMissing=安裝目錄中缺少檔案 %1。請重新取得安裝程式。
SetupFileCorrupt=安裝檔案已損毀。請重新取得安裝程式。
SetupFileCorruptOrWrongVer=安裝檔案已損毀，或與此版本的安裝程式不相容。請重新取得安裝程式。
InvalidParameter=命令列傳入了無效參數:%n%n%1
SetupAlreadyRunning=安裝程式已在執行。
WindowsVersionNotSupported=此程式不支援目前執行的 Windows 版本。
WindowsServicePackRequired=此程式需要 %1 Service Pack %2 或更新版本。
NotOnThisPlatform=此程式無法在 %1 上執行。
OnlyOnThisPlatform=此程式只能在 %1 上執行。
OnlyOnTheseArchitectures=此程式只能安裝在下列處理器架構的 Windows 上:%n%n%1
WinVersionTooLowError=此程式需要 %1 版本 %2 或更新版本。
WinVersionTooHighError=此程式無法安裝在 %1 版本 %2 或更新版本。
AdminPrivilegesRequired=您必須以系統管理員身分安裝此程式。
PowerUserPrivilegesRequired=您必須以系統管理員或 Power Users 群組成員身分安裝此程式。
SetupAppRunningError=安裝程式偵測到 %1 正在執行。%n%n請關閉所有執行個體，然後按「確定」繼續，或按「取消」離開。
UninstallAppRunningError=解除安裝程式偵測到 %1 正在執行。%n%n請關閉所有執行個體，然後按「確定」繼續，或按「取消」離開。

PrivilegesRequiredOverrideTitle=選擇安裝模式
PrivilegesRequiredOverrideInstruction=選擇安裝模式
PrivilegesRequiredOverrideText1=%1 可以為所有使用者安裝（需要系統管理員權限），或只為您安裝。
PrivilegesRequiredOverrideText2=%1 可以只為您安裝，或為所有使用者安裝（需要系統管理員權限）。
PrivilegesRequiredOverrideAllUsers=為所有使用者安裝(&A)
PrivilegesRequiredOverrideAllUsersRecommended=為所有使用者安裝（建議）(&A)
PrivilegesRequiredOverrideCurrentUser=只為我安裝(&M)
PrivilegesRequiredOverrideCurrentUserRecommended=只為我安裝（建議）(&M)

ErrorCreatingDir=安裝程式無法建立資料夾「%1」
ErrorTooManyFilesInDir=無法在資料夾「%1」中建立檔案，因為其中包含太多檔案

ExitSetupTitle=離開安裝程式
ExitSetupMessage=安裝尚未完成。如果現在離開，程式將不會被安裝。%n%n稍後可以再次執行安裝程式來完成安裝。是否現在離開？
AboutSetupMenuItem=關於安裝程式(&A)...
AboutSetupTitle=關於安裝程式
AboutSetupMessage=%1 版本 %2%n%3%n%n%1 網站:%n%4
AboutSetupNote=
TranslatorNote=

ButtonBack=< 上一步(&B)
ButtonNext=下一步(&N) >
ButtonInstall=安裝(&I)
ButtonOK=確定
ButtonCancel=取消
ButtonYes=是(&Y)
ButtonYesToAll=全部皆是(&A)
ButtonNo=否(&N)
ButtonNoToAll=全部皆否(&O)
ButtonFinish=完成(&F)
ButtonBrowse=瀏覽(&B)...
ButtonWizardBrowse=瀏覽(&R)...
ButtonNewFolder=建立新資料夾(&M)

SelectLanguageTitle=選擇安裝語言
SelectLanguageLabel=請選擇安裝期間要使用的語言:
ClickNext=按「下一步」繼續，或按「取消」離開安裝程式。
BeveledLabel=
BrowseDialogTitle=瀏覽資料夾
BrowseDialogLabel=請在下方清單中選擇資料夾，然後按「確定」。
NewFolderName=新資料夾

WelcomeLabel1=歡迎使用 [name] 安裝程式
WelcomeLabel2=此安裝程式將在您的電腦上安裝 [name/ver]。%n%n建議您在繼續之前先關閉其他應用程式。

WizardPassword=密碼
PasswordLabel1=此安裝程式受到密碼保護。
PasswordLabel3=請輸入密碼，然後按「下一步」繼續。密碼會區分大小寫。
PasswordEditLabel=密碼(&P):
IncorrectPassword=您輸入的密碼不正確。請重新輸入。

WizardLicense=授權合約
LicenseLabel=請閱讀下列授權合約。
LicenseLabel3=您必須接受合約條款才能繼續安裝。
LicenseAccepted=我同意(&A)
LicenseNotAccepted=我不同意(&D)

WizardInfoBefore=資訊
InfoBeforeLabel=繼續安裝之前，請閱讀下列重要資訊。
InfoBeforeClickLabel=準備好繼續時，請按「下一步」。
WizardInfoAfter=資訊
InfoAfterLabel=繼續之前，請閱讀下列重要資訊。
InfoAfterClickLabel=準備好繼續時，請按「下一步」。

WizardUserInfo=使用者資訊
UserInfoDesc=請輸入您的資訊。
UserInfoName=使用者名稱(&U):
UserInfoOrg=組織(&O):
UserInfoSerial=序號(&S):
UserInfoNameRequired=必須輸入使用者名稱。

WizardSelectDir=選擇安裝位置
SelectDirDesc=請選擇要安裝 [name] 的位置。
SelectDirLabel3=安裝程式將把 [name] 安裝到下列資料夾。
SelectDirBrowseLabel=按「下一步」繼續。若要選擇其他資料夾，請按「瀏覽」。
DiskSpaceGBLabel=至少需要 [gb] GB 磁碟空間。
DiskSpaceMBLabel=至少需要 [mb] MB 磁碟空間。
CannotInstallToNetworkDrive=無法安裝到網路磁碟機。
CannotInstallToUNCPath=無法安裝到 UNC 路徑。
InvalidPath=請輸入包含磁碟機代號的完整路徑。%n%n例如 C:\App 或 UNC 路徑 \\server\share。
InvalidDrive=選取的磁碟機或 UNC 共用不存在或無法存取。
DiskSpaceWarningTitle=磁碟空間不足
DiskSpaceWarning=安裝程式至少需要 %1 KB 磁碟空間，但選取的磁碟機只有 %2 KB 可用空間。%n%n是否仍要繼續？
DirNameTooLong=資料夾名稱或路徑太長。
InvalidDirName=資料夾名稱無效。
BadDirName32=資料夾名稱不得包含下列字元:%n%n%1
DirExistsTitle=資料夾已存在
DirExists=資料夾:%n%n%1%n%n已存在。是否仍要安裝到此資料夾？
DirDoesntExistTitle=資料夾不存在
DirDoesntExist=資料夾:%n%n%1%n%n不存在。是否要建立？

WizardSelectComponents=選擇元件
SelectComponentsDesc=請選擇要安裝的元件。
SelectComponentsLabel2=請選擇要安裝的元件，取消選取不想安裝的元件，然後按「下一步」。
FullInstallation=完整安裝
CompactInstallation=精簡安裝
CustomInstallation=自訂安裝
ComponentSize1=%1 KB
ComponentSize2=%1 MB
ComponentsDiskSpaceGBLabel=目前選取項目至少需要 [gb] GB 磁碟空間。
ComponentsDiskSpaceMBLabel=目前選取項目至少需要 [mb] MB 磁碟空間。
NoUninstallWarningTitle=元件已存在
NoUninstallWarning=安裝程式偵測到下列元件已安裝在您的電腦上:%n%n%1%n%n取消選取這些元件不會移除它們。是否仍要繼續？

WizardSelectTasks=選擇其他工作
SelectTasksDesc=請選擇要執行的其他工作。
SelectTasksLabel2=請選擇安裝 [name] 時要執行的其他工作，然後按「下一步」。

WizardSelectProgramGroup=選擇開始功能表資料夾
SelectStartMenuFolderDesc=請選擇要建立程式捷徑的位置。
SelectStartMenuFolderLabel3=安裝程式將在下列開始功能表資料夾中建立程式捷徑。
SelectStartMenuFolderBrowseLabel=按「下一步」繼續。若要選擇其他資料夾，請按「瀏覽」。
MustEnterGroupName=必須輸入資料夾名稱。
GroupNameTooLong=資料夾名稱或路徑太長。
InvalidGroupName=資料夾名稱無效。
BadGroupName=資料夾名稱不得包含下列字元:%n%n%1
NoProgramGroupCheck2=不要建立開始功能表資料夾(&D)

WizardReady=準備安裝
ReadyLabel1=安裝程式已準備好在您的電腦上安裝 [name]。
ReadyLabel2a=按「安裝」繼續，或按「上一步」檢視或變更設定。
ReadyLabel2b=按「安裝」繼續。
ReadyMemoUserInfo=使用者資訊:
ReadyMemoDir=安裝位置:
ReadyMemoType=安裝類型:
ReadyMemoComponents=選取的元件:
ReadyMemoGroup=開始功能表資料夾:
ReadyMemoTasks=其他工作:

DownloadingLabel2=正在下載其他檔案...
ButtonStopDownload=停止下載(&S)
StopDownload=確定要停止下載嗎？
ErrorDownloadAborted=下載已中止
ErrorDownloadFailed=下載失敗: %1 %2
ErrorDownloadSizeFailed=取得檔案大小失敗: %1 %2
ErrorDownloading=下載檔案時發生錯誤:
ErrorProgress=進度無效: %1 / %2
ErrorFileSize=檔案大小無效: 預期 %1，收到 %2

ExtractingLabel=正在解壓縮檔案...
ButtonStopExtraction=停止解壓縮(&S)
StopExtraction=確定要停止解壓縮嗎？
ErrorExtractionAborted=解壓縮已中止
ErrorExtractionFailed=解壓縮失敗: %1
ErrorExtracting=解壓縮壓縮檔時發生錯誤:
ArchiveIncorrectPassword=壓縮檔密碼不正確
ArchiveIsCorrupted=壓縮檔已損毀
ArchiveUnsupportedFormat=不支援的壓縮檔格式

WizardPreparing=正在準備安裝
PreparingDesc=安裝程式正在準備將 [name] 安裝到您的電腦。
PreviousInstallNotCompleted=先前的安裝或解除安裝尚未完成。必須重新啟動電腦才能完成。%n%n重新啟動後，請再次執行安裝程式。
CannotContinue=安裝程式無法繼續。請按「取消」離開。
ApplicationsFound=下列應用程式正在使用安裝程式需要更新的檔案。建議允許安裝程式自動關閉這些應用程式。
ApplicationsFound2=下列應用程式正在使用安裝程式需要更新的檔案。建議允許安裝程式自動關閉這些應用程式，安裝完成後會嘗試重新開啟。
CloseApplications=關閉應用程式(&A)
DontCloseApplications=不要關閉應用程式(&D)
ErrorCloseApplications=安裝程式無法自動關閉所有應用程式。建議您在繼續前手動關閉。
PrepareToInstallNeedsRestart=安裝程式必須重新啟動您的電腦。重新啟動後，請再次執行安裝程式以完成 [name] 的安裝。%n%n是否要現在重新啟動？

WizardInstalling=正在安裝
InstallingLabel=請稍候，安裝程式正在將 [name] 安裝到您的電腦。

FinishedHeadingLabel=安裝完成
FinishedLabelNoIcons=安裝程式已將 [name] 安裝到您的電腦。
FinishedLabel=安裝程式已將 [name] 安裝到您的電腦。您可以透過已建立的捷徑啟動應用程式。
ClickFinish=按「完成」離開安裝程式。
FinishedRestartLabel=必須重新啟動電腦才能完成 [name] 的安裝。是否現在重新啟動？
FinishedRestartMessage=必須重新啟動電腦才能完成 [name] 的安裝。%n%n是否現在重新啟動？
ShowReadmeCheck=是，我要檢視讀我檔案
YesRadio=是，立即重新啟動電腦(&Y)
NoRadio=否，稍後重新啟動電腦(&N)
RunEntryExec=執行 %1
RunEntryShellExec=檢視 %1

ChangeDiskTitle=安裝程式需要下一片磁碟
SelectDiskLabel2=請插入磁碟 %1，然後按「確定」。%n%n如果檔案不在下列資料夾中，請輸入正確路徑或按「瀏覽」選擇。
PathLabel=路徑(&P):
FileNotInDir2=在「%2」中找不到檔案「%1」。請插入正確磁碟或選擇其他資料夾。
SelectDirectoryLabel=請指定下一片磁碟的位置。

SetupAborted=安裝未完成。%n%n請修正問題後重新執行安裝程式。
AbortRetryIgnoreSelectAction=選擇動作
AbortRetryIgnoreRetry=重試(&T)
AbortRetryIgnoreIgnore=忽略錯誤並繼續(&I)
AbortRetryIgnoreCancel=取消安裝
RetryCancelSelectAction=選擇動作
RetryCancelRetry=重試(&T)
RetryCancelCancel=取消(&C)

StatusClosingApplications=正在關閉應用程式...
StatusCreateDirs=正在建立資料夾...
StatusExtractFiles=正在解壓縮檔案...
StatusDownloadFiles=正在下載檔案...
StatusCreateIcons=正在建立捷徑...
StatusCreateIniEntries=正在寫入 INI 項目...
StatusCreateRegistryEntries=正在更新登錄...
StatusRegisterFiles=正在註冊檔案...
StatusSavingUninstall=正在儲存解除安裝資訊...
StatusRunProgram=正在完成安裝...
StatusRestartingApplications=正在重新啟動應用程式...
StatusRollback=正在復原變更...

ErrorInternal2=內部錯誤: %1
ErrorFunctionFailedNoCode=%1 失敗
ErrorFunctionFailed=%1 失敗；代碼 %2
ErrorFunctionFailedWithMessage=%1 失敗；代碼 %2。%n%3
ErrorExecutingProgram=無法執行檔案:%n%1

ErrorRegOpenKey=無法開啟登錄機碼:%n%1\%2
ErrorRegCreateKey=無法建立登錄機碼:%n%1\%2
ErrorRegWriteKey=無法寫入登錄機碼:%n%1\%2
ErrorIniEntry=在檔案「%1」中建立 INI 項目時發生錯誤。

SourceDoesntExist=來源檔案「%1」不存在。
SourceIsCorrupted=來源檔案已損毀。
SourceVerificationFailed=來源檔案驗證失敗: %1
VerificationSignatureDoesntExist=簽章檔「%1」不存在。
VerificationSignatureInvalid=簽章檔「%1」無效。
VerificationKeyNotFound=簽章檔「%1」使用未知金鑰。
VerificationFileNameIncorrect=檔案名稱不正確。
VerificationFileTagIncorrect=檔案標籤不正確。
VerificationFileSizeIncorrect=檔案大小不正確。
VerificationFileHashIncorrect=檔案雜湊值不正確。
ExistingFileReadOnly2=無法取代現有檔案，因為它被標示為唯讀。
ExistingFileReadOnlyRetry=移除唯讀屬性並重試(&R)
ExistingFileReadOnlyKeepExisting=保留現有檔案(&K)
ErrorReadingExistingDest=讀取現有目的檔案時發生錯誤:
FileAbortRetryIgnoreSkipNotRecommended=略過此檔案（不建議）(&S)
FileAbortRetryIgnoreIgnoreNotRecommended=忽略錯誤並繼續（不建議）(&I)
FileExistsSelectAction=選擇動作
FileExists2=檔案已存在。
FileExistsOverwriteExisting=覆寫現有檔案
FileExistsKeepExisting=保留現有檔案(&O)
FileExistsOverwriteOrKeepAll=對後續衝突執行相同動作(&D)
ExistingFileNewerSelectAction=選擇動作
ExistingFileNewer2=現有檔案比安裝程式要安裝的檔案還新。
ExistingFileNewerOverwriteExisting=覆寫現有檔案(&O)
ExistingFileNewerKeepExisting=保留現有檔案(&K)（建議）
ExistingFileNewerOverwriteOrKeepAll=對後續衝突執行相同動作(&D)
ErrorChangingAttr=變更檔案屬性時發生錯誤:
ErrorCreatingTemp=在目的資料夾建立檔案時發生錯誤:
ErrorReadingSource=讀取來源檔案時發生錯誤:
ErrorCopying=複製檔案時發生錯誤:
ErrorReplacingExistingFile=取代現有檔案時發生錯誤:
ErrorRestartReplace=重新啟動後取代檔案失敗:
ErrorRenamingTemp=在目的資料夾重新命名檔案時發生錯誤:
ErrorRegisterServer=無法註冊 DLL/OCX 檔案: %1。
ErrorRegSvr32Failed=RegSvr32 失敗；結束代碼 %1
ErrorRegisterTypeLib=無法註冊型別程式庫: %1。

UninstallDisplayNameMark=%1 (%2)
UninstallDisplayNameMarks=%1 (%2, %3)
UninstallDisplayNameMark32Bit=32 位元
UninstallDisplayNameMark64Bit=64 位元
UninstallDisplayNameMarkAllUsers=所有使用者
UninstallDisplayNameMarkCurrentUser=目前使用者

ErrorOpeningReadme=開啟讀我檔案時發生錯誤。
ErrorRestartingComputer=安裝程式無法重新啟動電腦。請手動重新啟動。

UninstallNotFound=檔案「%1」不存在。無法解除安裝。
UninstallOpenError=無法開啟檔案「%1」。無法解除安裝。
UninstallUnsupportedVer=此版本的解除安裝程式無法識別記錄檔「%1」的格式。無法解除安裝。
UninstallUnknownEntry=解除安裝記錄檔包含未知項目 (%1)。
ConfirmUninstall=確定要完全移除 %1 及其所有元件嗎？
UninstallOnlyOnWin64=此程式只能在 64 位元 Windows 上解除安裝。
OnlyAdminCanUninstall=只有具有系統管理員權限的使用者才能解除安裝此程式。
UninstallStatusLabel=正在從您的電腦移除 %1，請稍候...
UninstalledAll=%1 已成功從您的電腦移除。
UninstalledMost=%1 解除安裝完成。%n%n部分檔案或元件無法移除，您可以手動刪除。
UninstalledAndNeedsRestart=必須重新啟動電腦才能完成 %1 的解除安裝。%n%n是否現在重新啟動？
UninstallDataCorrupted=檔案「%1」已損毀。無法解除安裝。

ConfirmDeleteSharedFileTitle=移除共用檔案
ConfirmDeleteSharedFile2=系統指出下列共用檔案已不再被任何程式使用。是否移除？%n%n%1%n%n如果移除後仍有程式需要它，該程式可能無法正常運作。不確定時建議選擇「否」。
SharedFileNameLabel=檔案名稱:
SharedFileLocationLabel=位置:
WizardUninstalling=正在解除安裝
StatusUninstalling=正在解除安裝 %1...

ShutdownBlockReasonInstallingApp=正在安裝 %1。
ShutdownBlockReasonUninstallingApp=正在解除安裝 %1。

[CustomMessages]
NameAndVersion=%1 版本 %2
AdditionalIcons=其他圖示:
CreateDesktopIcon=建立桌面圖示(&D)
CreateQuickLaunchIcon=建立快速啟動圖示(&Q)
ProgramOnTheWeb=%1 網站
UninstallProgram=解除安裝 %1
LaunchProgram=啟動 %1
AssocFileExtension=將 %1 與副檔名 %2 建立關聯(&A)
AssocingFileExtension=正在將 %1 與副檔名 %2 建立關聯...
AutoStartProgramGroupDescription=啟動:
AutoStartProgram=自動啟動 %1
AddonHostProgramNotFound=在選取的資料夾中找不到 %1。%n%n是否仍要繼續？
