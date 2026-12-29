Unicode true
!include "MUI2.nsh"
Name "PDF Editor"
OutFile "PDF-Editor-Setup.exe"
InstallDir "$LOCALAPPDATA\Programs\PDF Editor"
RequestExecutionLevel user
SetCompressor /SOLID lzma
!define MUI_ICON "icon.ico"
!define MUI_UNICON "icon.ico"
!define MUI_FINISHPAGE_RUN
!define MUI_FINISHPAGE_RUN_TEXT "Open PDF Editor"
!define MUI_FINISHPAGE_RUN_FUNCTION Launch
!define UNKEY "Software\Microsoft\Windows\CurrentVersion\Uninstall\PDFEditorLocal"
!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_LANGUAGE "English"
Var Edge

Function Launch
  ExecShell "open" "$SMPROGRAMS\PDF Editor.lnk"
FunctionEnd

Section
  SetOutPath "$INSTDIR"
  File "pdf-editor.html"
  File "icon.ico"
  File "LICENSES.txt"
  StrCpy $Edge "$PROGRAMFILES32\Microsoft\Edge\Application\msedge.exe"
  IfFileExists "$Edge" found
  StrCpy $Edge "$PROGRAMFILES64\Microsoft\Edge\Application\msedge.exe"
  IfFileExists "$Edge" found
  CreateShortcut "$DESKTOP\PDF Editor.lnk" "$INSTDIR\pdf-editor.html" "" "$INSTDIR\icon.ico"
  CreateShortcut "$SMPROGRAMS\PDF Editor.lnk" "$INSTDIR\pdf-editor.html" "" "$INSTDIR\icon.ico"
  Goto done
  found:
  CreateShortcut "$DESKTOP\PDF Editor.lnk" "$Edge" '--app="file:///$INSTDIR\pdf-editor.html"' "$INSTDIR\icon.ico"
  CreateShortcut "$SMPROGRAMS\PDF Editor.lnk" "$Edge" '--app="file:///$INSTDIR\pdf-editor.html"' "$INSTDIR\icon.ico"
  done:
  WriteUninstaller "$INSTDIR\Uninstall.exe"
  WriteRegStr HKCU "${UNKEY}" "DisplayName" "PDF Editor"
  WriteRegStr HKCU "${UNKEY}" "DisplayIcon" "$INSTDIR\icon.ico"
  WriteRegStr HKCU "${UNKEY}" "DisplayVersion" "1.0"
  WriteRegStr HKCU "${UNKEY}" "UninstallString" '"$INSTDIR\Uninstall.exe"'
SectionEnd

Section "Uninstall"
  Delete "$DESKTOP\PDF Editor.lnk"
  Delete "$SMPROGRAMS\PDF Editor.lnk"
  Delete "$INSTDIR\pdf-editor.html"
  Delete "$INSTDIR\icon.ico"
  Delete "$INSTDIR\LICENSES.txt"
  Delete "$INSTDIR\Uninstall.exe"
  RMDir "$INSTDIR"
  DeleteRegKey HKCU "${UNKEY}"
SectionEnd
