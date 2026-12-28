#Requires AutoHotkey v2.0
#SingleInstance Force
Persistent
SendMode "Input"
SetWorkingDir A_ScriptDir

;@Ahk2Exe-Set Name, HungarianAccents
;@Ahk2Exe-Set Description, macOS-style Hungarian accent input for Windows
;@Ahk2Exe-Set Copyright, MIT License
;@Ahk2Exe-SetMainIcon ..\assets\icon.ico

#Include lib\version.ahk
#Include lib\config.ahk
#Include lib\autostart.ahk
#Include lib\updater.ahk
#Include lib\updater_ui.ahk
#Include lib\tray.ahk
#Include lib\accents.ahk
#Include lib\settings_gui.ahk

global APP_NAME := "HungarianAccents"

; Named mutex so the Inno Setup installer can detect a running instance via
; its AppMutex= directive and close it before replacing files. Name matches
; the AppMutex in installer/HungarianAccents.iss.
;
; Deliberately session-local, not "Global\": creating a Global\ object needs
; SeCreateGlobalPrivilege, which a standard user does not have, and the
; installer runs with PrivilegesRequired=lowest. Inno opens the exact name it
; is given, so a session-local name is what both sides must agree on.
DllCall("CreateMutexW", "Ptr", 0, "Int", 0, "WStr", "HungarianAccents-7195D9C4")

AppConfigInit(APP_NAME)
AutostartInit(APP_NAME)
UpdaterInit(APP_NAME, "gemivnet", "hungarian-accents-for-windows")
SettingsLoad()

TrayInit(APP_NAME, [], ShowSettings, UpdaterCheckAndPrompt)

; Delayed background update check so launch is never blocked by network IO.
SetTimer(() => UpdaterCheckAndPrompt(false), -5000)

; Hotkeys — left or right Alt + letter triggers the accent handler. A group that is
; switched off in Settings has no hotkey, so Alt + its letter reaches the program.
#HotIf accentEnabled["acute"]
>!e::HandleAccent("acute")
<!e::HandleAccent("acute")
#HotIf accentEnabled["umlaut"]
>!u::HandleAccent("umlaut")
<!u::HandleAccent("umlaut")
#HotIf accentEnabled["doubleacute"]
>!j::HandleAccent("doubleacute")
<!j::HandleAccent("doubleacute")
#HotIf
