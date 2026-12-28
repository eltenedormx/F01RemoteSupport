Unicode true
RequestExecutionLevel user
!define MUI_ICON "Remote.ico"
!define MUI_UNICON "Remote.ico"
!define MUI_INSTFILESPAGE_PROGRESSBAR "smooth"
!include "MUI2.nsh"
!include "nsDialogs.nsh"
Name "F01Remote"
Caption "F01Remote"
OutFile "${OUTPUT}"
!getdllversion "${PAYLOAD}\F01Remote.exe" F01VER
VIProductVersion "${F01VER1}.${F01VER2}.${F01VER3}.${F01VER4}"
VIAddVersionKey "ProductName" "F01Remote"
VIAddVersionKey "CompanyName" "F01"
VIAddVersionKey "FileDescription" "F01Remote · Asistencia remota"
VIAddVersionKey "FileVersion" "${F01VER1}.${F01VER2}.${F01VER3}"
VIAddVersionKey "LegalCopyright" "F01 · Ver LICENSE y NOTICE"
BrandingText "F01  ·  f01mx.com"
SetCompressor /SOLID zlib
InstallDir "$LOCALAPPDATA\Programs\F01Remote"
!define UNKEY "Software\Microsoft\Windows\CurrentVersion\Uninstall\F01Remote"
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
  StrCpy $INSTDIR "$LOCALAPPDATA\Programs\F01Remote"
  StrCpy $Mode "once"
FunctionEnd
Function Choose
  !insertmacro MUI_HEADER_TEXT "F01Remote" "Elige cómo recibir soporte remoto."
  GetDlgItem $1 $HWNDPARENT 1
  SendMessage $1 ${WM_SETTEXT} 0 "STR:Continuar"
  nsDialogs::Create 1018
  Pop $0
  ${If} $0 == error
    Abort
  ${EndIf}
  CreateFont $2 "Segoe UI" 10 700
  ${NSD_CreateRadioButton} 4u 4u 96% 17u "Usar una vez"
  Pop $Once
  SendMessage $Once ${WM_SETFONT} $2 1
  SetCtlColors $Once 17375B transparent
  ${NSD_Check} $Once
  ${NSD_CreateLabel} 17u 23u 92% 24u "Abre F01Remote sin instalarlo. Al terminar el soporte, cierra la aplicación."
  Pop $0
  ${NSD_CreateRadioButton} 4u 51u 96% 17u "Instalar en este equipo"
  Pop $Install
  SendMessage $Install ${WM_SETFONT} $2 1
  SetCtlColors $Install 17375B transparent
  ${NSD_CreateLabel} 17u 70u 92% 25u "Guarda F01Remote y crea accesos directos en el escritorio y en el menú Inicio."
  Pop $0
  ${NSD_CreateLabel} 4u 108u 96% 26u "Autoriza el acceso solo si solicitaste soporte y verificaste los seis dígitos con tu técnico."
  Pop $0
  SetCtlColors $0 234877 transparent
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
  ; An install made under the previous name would stay listed beside this one.
  StrCpy $0 "$LOCALAPPDATA\Programs\F01RemoteSupport"
  ${If} $Mode == "install"
  ${AndIf} ${FileExists} "$0\Uninstall.exe"
    ExecWait '"$0\Uninstall.exe" /S _?=$0'
    Delete "$0\Uninstall.exe"
    RMDir "$0"
  ${EndIf}
  SetOutPath "$Root"
  File /r "${PAYLOAD}\*"
  ClearErrors
  SetOutPath "$Root"
  ${If} $Mode == "install"
    File /oname=f01pro.ico "Remote.ico"
    WriteUninstaller "$INSTDIR\Uninstall.exe"
    CreateShortcut "$SMPROGRAMS\F01Remote.lnk" "$INSTDIR\F01Remote.exe" "" "$INSTDIR\f01pro.ico" 0
    CreateShortcut "$DESKTOP\F01Remote.lnk" "$INSTDIR\F01Remote.exe" "" "$INSTDIR\f01pro.ico" 0
    WriteRegStr HKCU "${UNKEY}" "DisplayName" "F01Remote"
    WriteRegStr HKCU "${UNKEY}" "Publisher" "F01"
    WriteRegStr HKCU "${UNKEY}" "UninstallString" '"$INSTDIR\Uninstall.exe"'
    WriteRegStr HKCU "${UNKEY}" "DisplayIcon" "$INSTDIR\f01pro.ico"
    Exec '"$Root\F01Remote.exe"'
  ${Else}
    DetailPrint "Cierra F01Remote para terminar."
    ExecWait '"$Root\F01Remote.exe"'
  ${EndIf}
  IfErrors 0 +2
  MessageBox MB_ICONSTOP "No se pudo abrir F01Remote."
  SetOutPath "$TEMP"
  SetAutoClose true
SectionEnd
Section "Uninstall"
  Delete "$SMPROGRAMS\F01Remote.lnk"
  Delete "$DESKTOP\F01Remote.lnk"
  Delete "$INSTDIR\f01pro.ico"
  !include "${REMOVE_LIST}"
  Delete "$INSTDIR\Uninstall.exe"
  RMDir "$INSTDIR"
  DeleteRegKey HKCU "${UNKEY}"
SectionEnd
