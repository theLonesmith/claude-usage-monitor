; ─────────────────────────────────────────────────────────────────────────────
;  Claude Usage Monitor — Custom NSIS installer hooks
; ─────────────────────────────────────────────────────────────────────────────

; User data (config, history, Claude.ai logins) lives in this folder.
!define CUM_DATA "$APPDATA\claude-usage-monitor"
!define CUM_KEEP "$LOCALAPPDATA\claude-usage-monitor-upgrade-keep"

!macro customInit
  ; An update runs the OLD version's uninstaller first. The 1.0.3 uninstaller
  ; deletes the user-data folder even during an update, which logs people out
  ; and erases their history. Copy the data aside now (the original stays put,
  ; so cancelling the installer changes nothing); customInstall puts it back.
  RMDir /r "${CUM_KEEP}"
  ${If} ${FileExists} "${CUM_DATA}\*.*"
    CreateDirectory "${CUM_KEEP}"
    CopyFiles /SILENT "${CUM_DATA}\*.*" "${CUM_KEEP}"
  ${EndIf}
!macroend

!macro customInstall
  ; Overwrite the DisplayName registry entry to remove the version suffix.
  ; SHCTX resolves to HKCU for per-user installs (our default).
  WriteRegStr SHCTX "Software\Microsoft\Windows\CurrentVersion\Uninstall\${APP_GUID}" \
    "DisplayName" "Claude Usage Monitor"

  ; Restore user data if the old uninstaller deleted it during this update.
  ${If} ${FileExists} "${CUM_KEEP}\*.*"
    ${IfNot} ${FileExists} "${CUM_DATA}\*.*"
      CreateDirectory "${CUM_DATA}"
      CopyFiles /SILENT "${CUM_KEEP}\*.*" "${CUM_DATA}"
    ${EndIf}
  ${EndIf}
  RMDir /r "${CUM_KEEP}"
!macroend

!macro customUnInstall
  ; Kill any running instance before deleting files.
  ; /F = force terminate, /T = also kill child processes (Electron renderer, GPU helper, etc.)
  DetailPrint "Stopping Claude Usage Monitor..."
  nsExec::ExecToLog 'taskkill /F /T /IM "Claude Usage Monitor.exe"'
  Sleep 4000
  ; Force-remove install directory contents. The uninstaller exe itself runs
  ; from this folder so Windows keeps the directory handle open — the empty
  ; folder will remain after uninstall. This is a known NSIS limitation.
  RMDir /r "$INSTDIR"
  ; User data is removed by electron-builder's deleteAppDataOnUninstall
  ; (package.json), which deletes it on a real uninstall but keeps it during
  ; an update. (1.0.3 deleted it here unconditionally, wiping it on updates.)
!macroend
