Unicode true
RequestExecutionLevel user
!include "MUI2.nsh"
!include "nsDialogs.nsh"
Name "F01 Remote"
Caption "F01 Remote"
OutFile "${OUTPUT}"
Icon "Remote.ico"
UninstallIcon "Remote.ico"
BrandingText "F01  ·  f01mx.com"
SetCompressor /SOLID zlib
InstallDir "$LOCALAPPDATA\Programs\F01RemoteSupport"
!define UNKEY "Software\Microsoft\Windows\CurrentVersion\Uninstall\F01RemoteSupport"
Var Once
Var Install
Var Mode
Var Root
Page custom Choose Leave
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_LANGUAGE "Spanish"
Function .onInit
  IfSilent 0 +2
  Abort
  StrCpy $INSTDIR "$LOCALAPPDATA\Programs\F01RemoteSupport"
  StrCpy $Mode "once"
FunctionEnd
Function Choose
  nsDialogs::Create 1018
  Pop $0
  ${If} $0 == error
    Abort
  ${EndIf}
  ${NSD_CreateLabel} 0 0 100% 18u "¿Cómo quieres usar F01 Remote?"
  Pop $0
  ${NSD_CreateRadioButton} 0 22u 100% 14u "Usar una vez"
  Pop $Once
  ${NSD_Check} $Once
  ${NSD_CreateLabel} 12u 38u 96% 24u "Abre el programa sin instalarlo. Cierra la aplicación al terminar el soporte."
  Pop $0
  ${NSD_CreateRadioButton} 0 65u 100% 14u "Instalar para este usuario"
  Pop $Install
  ${NSD_CreateLabel} 12u 81u 96% 24u "Agrega un acceso al menú Inicio. Podrás desinstalarlo desde Aplicaciones."
  Pop $0
  ${NSD_CreateLabel} 0 111u 100% 26u "Permite el acceso solo si solicitaste soporte y verificaste el código con tu técnico."
  Pop $0
  nsDialogs::Show
FunctionEnd
Function Leave
  ${NSD_GetState} $Install $0
  ${If} $0 == ${BST_CHECKED}
    StrCpy $Mode "install"
  ${EndIf}
FunctionEnd
Section
  SetOverwrite on
  ${If} $Mode == "once"
    InitPluginsDir
    StrCpy $Root "$PLUGINSDIR\F01Remote"
  ${Else}
    StrCpy $Root "$INSTDIR"
  ${EndIf}
  SetOutPath "$Root"
  File /r "${PAYLOAD}\*"
  ClearErrors
  SetOutPath "$Root"
  ${If} $Mode == "install"
    WriteUninstaller "$INSTDIR\Uninstall.exe"
    CreateShortcut "$SMPROGRAMS\F01 Remote.lnk" "$INSTDIR\F01RemoteSupport.exe"
    WriteRegStr HKCU "${UNKEY}" "DisplayName" "F01 Remote"
    WriteRegStr HKCU "${UNKEY}" "Publisher" "F01"
    WriteRegStr HKCU "${UNKEY}" "UninstallString" '"$INSTDIR\Uninstall.exe"'
    WriteRegStr HKCU "${UNKEY}" "DisplayIcon" "$INSTDIR\F01RemoteSupport.exe"
    Exec '"$Root\F01RemoteSupport.exe"'
  ${Else}
    DetailPrint "Cierra F01 Remote para terminar."
    ExecWait '"$Root\F01RemoteSupport.exe"'
  ${EndIf}
  IfErrors 0 +2
  MessageBox MB_ICONSTOP "No se pudo abrir F01 Remote."
  SetOutPath "$TEMP"
  SetAutoClose true
SectionEnd
Section "Uninstall"
  Delete "$SMPROGRAMS\F01 Remote.lnk"
  !include "${REMOVE_LIST}"
  Delete "$INSTDIR\Uninstall.exe"
  RMDir "$INSTDIR"
  DeleteRegKey HKCU "${UNKEY}"
SectionEnd
