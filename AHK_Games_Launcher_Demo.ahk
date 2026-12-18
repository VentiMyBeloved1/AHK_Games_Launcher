;Create a log file
Log_file_prefix := A_Now
FileAppend(A_Now "Auto sign in games_Complex_Lite is running`n", A_ScriptDir "\Logs\Auto sign in games-" Log_file_prefix ".txt") 
SetTitleMatchMode 1
!Pause::Pause -1

Run "H:\Games1\SilverPalaceLauncherCN\Launcher.exe"
Run "H:\Games1\AzurPromilia\1.0.2.2\launcher.exe source=2"
Run "E:\Games1\Neverness To Everness\NTELauncher\NTEGame.exe"
Run "J:\Program1\Gaming\Hypergryph Launcher\1.7.4\Games.exe"
Run "F:\Games1\CalabiYau\CalabiYau.exe"

WinWait("卡拉彼丘", , 180)
Sleep(3000)
Loop_Log_in_StrinovaCN:
Loop(50) {
    WinActivate("卡拉彼丘")
    Sleep(50)
    if (ImageSearch(&Log_inX, &Log_inY, 62, 483, 220, 521, "*128 " A_ScriptDir "\StrinovaCN\Launcher_Signin.png")=1
    ) {
        Sleep(2)
        Send "{Click 120 502}"
        ;Sleep(1000)
        break       
    } else {
        FileAppend(A_Now "-The Log_in button not found! `n", A_Scriptdir "\Logs\Auto sign in games-" Log_file_prefix ".txt")
        Sleep(500)
        continue 
    }
}
Loop_Log_in_StrinovaCN_QQ:
Loop(50) {
    WinActivate("卡拉彼丘")
    Sleep(50)
    if (ImageSearch(&Log_inX, &Log_inY, 145, 324, 229, 409, "*128 " A_ScriptDir "\StrinovaCN\Launcher_Signin_QQ.png")=1
    ) {
        Sleep(2)
        Send "{Click 182 365}"
        Sleep(2000)
        break 
    } else {
        FileAppend(A_Now "-The Launcher_Signin_QQ button not found! `n", A_Scriptdir "\Logs\Auto sign in games-" Log_file_prefix ".txt")
        Sleep(500)
        continue 
    }
}
Loop_start_StrinovaCN:
Loop(50) {
    WinActivate("卡拉彼丘")
    Sleep(50)
    if  (ImageSearch(&Log_inX, &Log_inY, 966, 583, 1255, 687, "*128 " A_ScriptDir "\StrinovaCN\start.png")=1
    ) {
        Sleep(2)
        Send "{Click 1086 651}"
        Sleep(2)
        Send "{Click 0 0 0}"
        break 
    } else if (
        ImageSearch(&Log_inX, &Log_inY, 966, 583, 1255, 687, "*128 " A_ScriptDir "\StrinovaCN\Launcher_Update.png")=1
    ) {
        Sleep(2)
        Send "{Click 1086 651}"
        break
    } else {
        FileAppend(A_Now "-The Start button not found! `n", A_Scriptdir "\Logs\Auto sign in games-" Log_file_prefix ".txt")
        Sleep(500)
        continue 
    }
}

WinWait("鹰角启动器", , 180)
;Sleep(2000)
Loop_Start_the_game_ArknightsEndfield:
Loop(50) {
    WinActivate "鹰角启动器"
    Sleep(50)
    if (ImageSearch(&Launch_ArknightsEndfield_X, &Launch_ArknightsEndfield_Y, 974, 606, 1216, 688, "*0 " A_ScriptDir "\ArknightsEndfield\Launcher_start.png")=1
    ) {
        Sleep(2)
        Click Launch_ArknightsEndfield_X, Launch_ArknightsEndfield_Y
        break 
    } else if (
        ImageSearch(&Launch_ArknightsEndfield_X, &Launch_ArknightsEndfield_Y, 0, 0, 1216, 688, "*0 " A_ScriptDir "\ArknightsEndfield\Launcher_update.png")=1
    ) {
        Sleep(2)
        Click Launch_ArknightsEndfield_X, Launch_ArknightsEndfield_Y
        break
    } else {
        FileAppend(A_Now "-The Start button not found! `n", A_Scriptdir "\Logs\Auto sign in games-" Log_file_prefix ".txt")
        Sleep(500)
        continue 
    }
}

WinWait("白银之城", , 180)
Loop_Start_the_game_SilverPalace:
Loop(50) {
    WinActivate "白银之城"
    Sleep(50)  
    if  (ImageSearch(&Launch_SilverPalace_X, &Launch_SilverPalace_Y, 971, 549, 1252, 636, "*0 " A_ScriptDir "\SilverPalace\start.png")=1) {
        Sleep(2)
        Click Launch_SilverPalace_X, Launch_SilverPalace_Y
        break
    } else {
        FileAppend(A_Now "-The Start button not found! `n", A_Scriptdir "\Logs\Auto sign in games-" Log_file_prefix ".txt")
        Sleep(2)
        continue
    }
}
;Sleep(2)
Loop_ignore_driver_update_SilverPalace:
Loop(50) {
    WinActivate "白银之城"
    Sleep(50)   
    if  (ImageSearch(&Launch_SilverPalace_X, &Launch_SilverPalace_Y, 0, 0, 438, 433, "*0 " A_ScriptDir "\SilverPalace\ignore_driver_update.png")=1) {
        Sleep(2)
        Click Launch_SilverPalace_X, Launch_SilverPalace_Y 
        break
    } else {
        FileAppend(A_Now "-The ignore button not found! `n", A_Scriptdir "\Logs\Auto sign in games-" Log_file_prefix ".txt")
        Sleep(50)
        continue
    }
}

WinWait("异环启动器", , 180)
;Sleep(3000)
Loop_Start_the_game_NevernessToEvernessCN:
Loop(50) {
    WinActivate "异环启动器"
    Sleep(50)
    if  (ImageSearch(&Launch_NevernessToEverness_X, &Launch_NevernessToEverness_Y, 974, 606, 1216, 688, "*16 " A_ScriptDir "\NevernessToEvernessCN\Launcher_start.png")=1
    ) {
        Sleep(2)
        Click Launch_NevernessToEverness_X, Launch_NevernessToEverness_Y
        break 
    } else if (
        ImageSearch(&Launch_NevernessToEverness_X, &Launch_NevernessToEverness_Y, 974, 606, 1216, 688, "*16 " A_ScriptDir "\NevernessToEvernessCN\Launcher_game_update.png")=1
    ) {
        Sleep(2)
        Click Launch_NevernessToEverness_X, Launch_NevernessToEverness_Y
        break
    } 
    else if (
        ImageSearch(&Launch_NevernessToEverness_X, &Launch_NevernessToEverness_Y, 0, 0, 1216, 688, "*16 " A_ScriptDir "\NevernessToEvernessCN\Launcher_update.png")=1
    ) {
        Sleep(2)
        Click Launch_NevernessToEverness_X, Launch_NevernessToEverness_Y
        goto Loop_Start_the_game_AzurPromilia
    } else {
        FileAppend(A_Now "-The Start button not found! `n", A_Scriptdir "\Logs\Auto sign in games-" Log_file_prefix ".txt")
        Sleep(500)
        continue 
    }
}
Sleep(200)
Loop_AfterBurnerConflictWarning_NevernessToEvernessCN:
Loop(50) {
    WinActivate "异环启动器"
    Sleep(50) 
    if  (ImageSearch(&Launch_NevernessToEverness_X, &Launch_NevernessToEverness_Y, 588, 404, 912, 496, "*16 " A_ScriptDir "\NevernessToEvernessCN\AfterBurnerConflictWarning.png")=1) {
        Sleep(2)
        Click Launch_NevernessToEverness_X, Launch_NevernessToEverness_Y
        break 
    } else {
        FileAppend(A_Now "-The Ignore button not found! `n", A_Scriptdir "\Logs\Auto sign in games-" Log_file_prefix ".txt")
        Sleep(50)
        continue 
    }
}
;Sleep(2)
Loop_NoticeConfirm_NevernessToEvernessCN:
Loop(50) {
    WinActivate "异环启动器"
    Sleep(50) 
    if  (ImageSearch(&Launch_NevernessToEverness_X, &Launch_NevernessToEverness_Y, 694, 390, 912, 496, "*16 " A_ScriptDir "\NevernessToEvernessCN\NoticeConfirm.png")=1) {
        Sleep(2)
        Click Launch_NevernessToEverness_X, Launch_NevernessToEverness_Y
        break 
    } else {
        FileAppend(A_Now "-The Confirm button not found! `n", A_Scriptdir "\Logs\Auto sign in games-" Log_file_prefix ".txt")
        Sleep(50)
        continue 
    }
}

WinWait("蓝色星原：旅谣", , 180)
Loop_Start_the_game_AzurPromilia:
Loop(50) {
    WinActivate "蓝色星原：旅谣"
    Sleep(50)  
    if  (ImageSearch(&Launch_AzurPromilia_X, &Launch_AzurPromilia_Y, 869, 643, 1163, 730, "*128 " A_ScriptDir "\AzurPromiliaCN\Launcher_start.png")=1) {
        Sleep(2)
        Click Launch_AzurPromilia_X, Launch_AzurPromilia_Y
        break
    } else {
        FileAppend(A_Now "-The Start button not found! `n", A_Scriptdir "\Logs\Auto sign in games-" Log_file_prefix ".txt")
        Sleep(2)
        continue
    }
}

WinWait("卡拉彼丘", , 300)
WinMove(-7, 298, , , "卡拉彼丘")
WinActivate "卡拉彼丘"
WinWait("Endfield", , 300)
WinMove(-7, 0, , , "Endfield")
WinActivate "Endfield"
WinWait("AzurPromilia", , 300)
WinMove(631, 0, , , "AzurPromilia")
WinActivate "AzurPromilia"
WinWait("SilverPalace", , 300) 
WinMove(-7, 298, , , "SilverPalace")
WinActivate "SilverPalace"
WinWait("异环", , 300)
WinMove(631, 298, , , "异环")
WinActivate "异环"

FileAppend(A_Now "Auto sign in games_Complex_Lite Automation tasks completed !`n", A_ScriptDir "\Logs\Auto sign in games-" Log_file_prefix ".txt") 
ExitApp