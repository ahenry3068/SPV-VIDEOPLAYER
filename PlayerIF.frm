': Generated for InForm-PE
'-----------------------------------------------------------
SUB __UI_LoadForm

    DIM __UI_NewID AS LONG, __UI_RegisterResult AS LONG

    __UI_NewID = __UI_NewControl(__UI_Type_Form, "PlayerIF", 960, 620, 0, 0, 0)
    __UI_RegisterResult = 0
    SetTheme "light"
    SetCaption __UI_NewID, "X16 Movie Player"
    Control(__UI_NewID).Font = SetFont("segoeui.ttf?arial.ttf?Arial.ttf?Helvetica.ttc?Geneva.ttf?truetype/liberation/LiberationSans-Regular.ttf?TTF/arial.ttf?InForm/resources/NotoMono-Regular.ttf?cour.ttf?Courier.ttc", 12)
    Control(__UI_NewID).CenteredWindow = True
    Control(__UI_NewID).CanResize = True
    $RESIZE:ON

    __UI_NewID = __UI_NewControl(__UI_Type_MenuBar, "mnuFile", 40, 21, 8, 0, 0)
    __UI_RegisterResult = 0
    SetCaption __UI_NewID, "&File"
    Control(__UI_NewID).HasBorder = False

    __UI_NewID = __UI_NewControl(__UI_Type_MenuItem, "mnuOpen", 230, 21, 0, 4, __UI_GetID("mnuFile"))
    __UI_RegisterResult = 0
    SetCaption __UI_NewID, "Open video..."
    Control(__UI_NewID).HasBorder = False

    __UI_NewID = __UI_NewControl(__UI_Type_MenuItem, "mnuOpenURL", 230, 21, 0, 25, __UI_GetID("mnuFile"))
    __UI_RegisterResult = 0
    SetCaption __UI_NewID, "Open file or Internet URL..."
    Control(__UI_NewID).HasBorder = False

    __UI_NewID = __UI_NewControl(__UI_Type_MenuItem, "mnuWritePrg", 230, 21, 0, 46, __UI_GetID("mnuFile"))
    __UI_RegisterResult = 0
    SetCaption __UI_NewID, "Write X16 .PRG player (SPV)"
    Control(__UI_NewID).HasBorder = False

    __UI_NewID = __UI_NewControl(__UI_Type_MenuItem, "mnuRemBM", 230, 21, 0, 67, __UI_GetID("mnuFile"))
    __UI_RegisterResult = 0
    SetCaption __UI_NewID, "Remove bookmark and restart"
    Control(__UI_NewID).HasBorder = False

    __UI_NewID = __UI_NewControl(__UI_Type_MenuItem, "mnuExit", 230, 21, 0, 88, __UI_GetID("mnuFile"))
    __UI_RegisterResult = 0
    SetCaption __UI_NewID, "Exit"
    Control(__UI_NewID).HasBorder = False

    __UI_NewID = __UI_NewControl(__UI_Type_MenuBar, "mnuPlay", 40, 21, 52, 0, 0)
    __UI_RegisterResult = 0
    SetCaption __UI_NewID, "&Play"
    Control(__UI_NewID).HasBorder = False

    __UI_NewID = __UI_NewControl(__UI_Type_MenuItem, "mnuPlayPause", 230, 21, 0, 4, __UI_GetID("mnuPlay"))
    __UI_RegisterResult = 0
    SetCaption __UI_NewID, "Play / Pause"
    Control(__UI_NewID).HasBorder = False

    __UI_NewID = __UI_NewControl(__UI_Type_MenuItem, "mnuStop", 230, 21, 0, 25, __UI_GetID("mnuPlay"))
    __UI_RegisterResult = 0
    SetCaption __UI_NewID, "Stop"
    Control(__UI_NewID).HasBorder = False

    __UI_NewID = __UI_NewControl(__UI_Type_MenuItem, "mnuRew", 230, 21, 0, 46, __UI_GetID("mnuPlay"))
    __UI_RegisterResult = 0
    SetCaption __UI_NewID, "Rewind (4 s)"
    Control(__UI_NewID).HasBorder = False

    __UI_NewID = __UI_NewControl(__UI_Type_MenuItem, "mnuFF", 230, 21, 0, 67, __UI_GetID("mnuPlay"))
    __UI_RegisterResult = 0
    SetCaption __UI_NewID, "Fast forward (4 s)"
    Control(__UI_NewID).HasBorder = False

    __UI_NewID = __UI_NewControl(__UI_Type_MenuItem, "mnuPrev", 230, 21, 0, 88, __UI_GetID("mnuPlay"))
    __UI_RegisterResult = 0
    SetCaption __UI_NewID, "Previous video"
    Control(__UI_NewID).HasBorder = False

    __UI_NewID = __UI_NewControl(__UI_Type_MenuItem, "mnuNext", 230, 21, 0, 109, __UI_GetID("mnuPlay"))
    __UI_RegisterResult = 0
    SetCaption __UI_NewID, "Next video"
    Control(__UI_NewID).HasBorder = False

    __UI_NewID = __UI_NewControl(__UI_Type_MenuItem, "mnuLoop", 230, 21, 0, 130, __UI_GetID("mnuPlay"))
    __UI_RegisterResult = 0
    SetCaption __UI_NewID, "Loop: off"
    Control(__UI_NewID).HasBorder = False

    __UI_NewID = __UI_NewControl(__UI_Type_MenuBar, "mnuView", 40, 21, 96, 0, 0)
    __UI_RegisterResult = 0
    SetCaption __UI_NewID, "&View"
    Control(__UI_NewID).HasBorder = False

    __UI_NewID = __UI_NewControl(__UI_Type_MenuItem, "mnuInfo", 230, 21, 0, 4, __UI_GetID("mnuView"))
    __UI_RegisterResult = 0
    SetCaption __UI_NewID, "Information screen"
    Control(__UI_NewID).HasBorder = False

    __UI_NewID = __UI_NewControl(__UI_Type_MenuItem, "mnuZoom", 230, 21, 0, 25, __UI_GetID("mnuView"))
    __UI_RegisterResult = 0
    SetCaption __UI_NewID, "Zoom window"
    Control(__UI_NewID).HasBorder = False

    __UI_NewID = __UI_NewControl(__UI_Type_MenuItem, "mnuFull", 230, 21, 0, 46, __UI_GetID("mnuView"))
    __UI_RegisterResult = 0
    SetCaption __UI_NewID, "Full screen"
    Control(__UI_NewID).HasBorder = False

    __UI_NewID = __UI_NewControl(__UI_Type_MenuItem, "mnuMute", 230, 21, 0, 67, __UI_GetID("mnuView"))
    __UI_RegisterResult = 0
    SetCaption __UI_NewID, "Mute"
    Control(__UI_NewID).HasBorder = False

    __UI_NewID = __UI_NewControl(__UI_Type_MenuBar, "mnuVideo", 48, 21, 140, 0, 0)
    __UI_RegisterResult = 0
    SetCaption __UI_NewID, "Vi&deo"
    Control(__UI_NewID).HasBorder = False

    __UI_NewID = __UI_NewControl(__UI_Type_MenuItem, "mnuFpsUp", 230, 21, 0, 4, __UI_GetID("mnuVideo"))
    __UI_RegisterResult = 0
    SetCaption __UI_NewID, "Frame rate +0.25 (SPV)"
    Control(__UI_NewID).HasBorder = False

    __UI_NewID = __UI_NewControl(__UI_Type_MenuItem, "mnuFpsDn", 230, 21, 0, 25, __UI_GetID("mnuVideo"))
    __UI_RegisterResult = 0
    SetCaption __UI_NewID, "Frame rate -0.25 (SPV)"
    Control(__UI_NewID).HasBorder = False

    __UI_NewID = __UI_NewControl(__UI_Type_MenuItem, "mnuFpsReset", 230, 21, 0, 46, __UI_GetID("mnuVideo"))
    __UI_RegisterResult = 0
    SetCaption __UI_NewID, "Frame rate reset (SPV)"
    Control(__UI_NewID).HasBorder = False

    __UI_NewID = __UI_NewControl(__UI_Type_MenuBar, "mnuHelp", 40, 21, 192, 0, 0)
    __UI_RegisterResult = 0
    SetCaption __UI_NewID, "&Help"
    Control(__UI_NewID).HasBorder = False

    __UI_NewID = __UI_NewControl(__UI_Type_MenuItem, "mnuAbout", 230, 21, 0, 4, __UI_GetID("mnuHelp"))
    __UI_RegisterResult = 0
    SetCaption __UI_NewID, "&About X16 Movie Player..."
    Control(__UI_NewID).HasBorder = False

    __UI_NewID = __UI_NewControl(__UI_Type_PictureBox, "VideoPB", 960, 514, 0, 22, 0)
    __UI_RegisterResult = 0
    Control(__UI_NewID).HasBorder = False
    Control(__UI_NewID).Align = __UI_Center
    Control(__UI_NewID).VAlign = __UI_Middle

    __UI_NewID = __UI_NewControl(__UI_Type_PictureBox, "InfoPB", 960, 514, 0, 22, 0)
    __UI_RegisterResult = 0
    Control(__UI_NewID).HasBorder = False
    Control(__UI_NewID).Align = __UI_Center
    Control(__UI_NewID).VAlign = __UI_Middle
    Control(__UI_NewID).Hidden = True

    __UI_NewID = __UI_NewControl(__UI_Type_Frame, "CtlFR", 960, 84, 0, 536, 0)
    __UI_RegisterResult = 0
    Control(__UI_NewID).HasBorder = False

    __UI_NewID = __UI_NewControl(__UI_Type_Label, "TimeLB", 76, 22, 8, 6, __UI_GetID("CtlFR"))
    __UI_RegisterResult = 0
    SetCaption __UI_NewID, "0:00:00"
    Control(__UI_NewID).VAlign = __UI_Middle

    __UI_NewID = __UI_NewControl(__UI_Type_TrackBar, "SeekSL", 784, 26, 88, 4, __UI_GetID("CtlFR"))
    __UI_RegisterResult = 0
    Control(__UI_NewID).HasBorder = False
    Control(__UI_NewID).Min = 0
    Control(__UI_NewID).Max = 1000
    Control(__UI_NewID).Value = 0
    Control(__UI_NewID).Interval = 1
    Control(__UI_NewID).CanHaveFocus = False

    __UI_NewID = __UI_NewControl(__UI_Type_Label, "TotLB", 72, 22, 880, 6, __UI_GetID("CtlFR"))
    __UI_RegisterResult = 0
    SetCaption __UI_NewID, "0:00:00"
    Control(__UI_NewID).VAlign = __UI_Middle
    Control(__UI_NewID).Align = __UI_Right

    __UI_NewID = __UI_NewControl(__UI_Type_Button, "OpenBtn", 64, 30, 8, 42, __UI_GetID("CtlFR"))
    __UI_RegisterResult = 0
    SetCaption __UI_NewID, "Open"
    Control(__UI_NewID).CanHaveFocus = False

    __UI_NewID = __UI_NewControl(__UI_Type_Button, "InfoBtn", 60, 30, 76, 42, __UI_GetID("CtlFR"))
    __UI_RegisterResult = 0
    SetCaption __UI_NewID, "Info"
    Control(__UI_NewID).CanHaveFocus = False

    __UI_NewID = __UI_NewControl(__UI_Type_Button, "PrevBtn", 44, 30, 0, 42, __UI_GetID("CtlFR"))
    __UI_RegisterResult = 0
    SetCaption __UI_NewID, "|<"
    Control(__UI_NewID).CanHaveFocus = False

    __UI_NewID = __UI_NewControl(__UI_Type_Button, "RewBtn", 48, 30, 0, 42, __UI_GetID("CtlFR"))
    __UI_RegisterResult = 0
    SetCaption __UI_NewID, "<<"
    Control(__UI_NewID).CanHaveFocus = False

    __UI_NewID = __UI_NewControl(__UI_Type_Button, "PlayBtn", 76, 30, 0, 42, __UI_GetID("CtlFR"))
    __UI_RegisterResult = 0
    SetCaption __UI_NewID, "Play"
    Control(__UI_NewID).CanHaveFocus = False

    __UI_NewID = __UI_NewControl(__UI_Type_Button, "StopBtn", 56, 30, 0, 42, __UI_GetID("CtlFR"))
    __UI_RegisterResult = 0
    SetCaption __UI_NewID, "Stop"
    Control(__UI_NewID).CanHaveFocus = False

    __UI_NewID = __UI_NewControl(__UI_Type_Button, "FFBtn", 48, 30, 0, 42, __UI_GetID("CtlFR"))
    __UI_RegisterResult = 0
    SetCaption __UI_NewID, ">>"
    Control(__UI_NewID).CanHaveFocus = False

    __UI_NewID = __UI_NewControl(__UI_Type_Button, "NextBtn", 44, 30, 0, 42, __UI_GetID("CtlFR"))
    __UI_RegisterResult = 0
    SetCaption __UI_NewID, ">|"
    Control(__UI_NewID).CanHaveFocus = False

    __UI_NewID = __UI_NewControl(__UI_Type_Button, "FullBtn", 84, 30, 0, 42, __UI_GetID("CtlFR"))
    __UI_RegisterResult = 0
    SetCaption __UI_NewID, "Full screen"
    Control(__UI_NewID).CanHaveFocus = False

    __UI_NewID = __UI_NewControl(__UI_Type_Button, "MuteBtn", 56, 30, 0, 42, __UI_GetID("CtlFR"))
    __UI_RegisterResult = 0
    SetCaption __UI_NewID, "Mute"
    Control(__UI_NewID).CanHaveFocus = False

    __UI_NewID = __UI_NewControl(__UI_Type_TrackBar, "VolSL", 100, 26, 0, 44, __UI_GetID("CtlFR"))
    __UI_RegisterResult = 0
    Control(__UI_NewID).HasBorder = False
    Control(__UI_NewID).Min = 0
    Control(__UI_NewID).Max = 200
    Control(__UI_NewID).Value = 150
    Control(__UI_NewID).Interval = 1
    Control(__UI_NewID).CanHaveFocus = False

    __UI_NewID = __UI_NewControl(__UI_Type_Frame, "UrlFR", 560, 176, 200, 150, 0)
    __UI_RegisterResult = 0
    SetCaption __UI_NewID, "Open file or Internet URL"
    Control(__UI_NewID).HasBorder = True
    Control(__UI_NewID).Hidden = True

    __UI_NewID = __UI_NewControl(__UI_Type_Label, "UrlLB1", 536, 20, 12, 22, __UI_GetID("UrlFR"))
    __UI_RegisterResult = 0
    SetCaption __UI_NewID, "Type a video file name or an Internet address (URL), or pick a saved one."
    Control(__UI_NewID).VAlign = __UI_Middle

    __UI_NewID = __UI_NewControl(__UI_Type_Label, "UrlLB2", 536, 20, 12, 42, __UI_GetID("UrlFR"))
    __UI_RegisterResult = 0
    SetCaption __UI_NewID, "Example: https://images.videolan.org/images/vlc-player.mp4"
    Control(__UI_NewID).VAlign = __UI_Middle

    __UI_NewID = __UI_NewControl(__UI_Type_Label, "UrlLB3", 60, 22, 12, 72, __UI_GetID("UrlFR"))
    __UI_RegisterResult = 0
    SetCaption __UI_NewID, "Saved:"
    Control(__UI_NewID).VAlign = __UI_Middle

    __UI_NewID = __UI_NewControl(__UI_Type_DropdownList, "UrlDD", 464, 23, 76, 72, __UI_GetID("UrlFR"))
    Control(__UI_NewID).HasBorder = True
    Control(__UI_NewID).CanHaveFocus = True

    __UI_NewID = __UI_NewControl(__UI_Type_Label, "UrlLB4", 60, 22, 12, 100, __UI_GetID("UrlFR"))
    __UI_RegisterResult = 0
    SetCaption __UI_NewID, "Open:"
    Control(__UI_NewID).VAlign = __UI_Middle

    __UI_NewID = __UI_NewControl(__UI_Type_TextBox, "UrlTB", 464, 23, 76, 100, __UI_GetID("UrlFR"))
    Control(__UI_NewID).HasBorder = True
    Control(__UI_NewID).CanHaveFocus = True
    Control(__UI_NewID).Max = 1000

    __UI_NewID = __UI_NewControl(__UI_Type_Button, "UrlDel", 130, 30, 12, 136, __UI_GetID("UrlFR"))
    __UI_RegisterResult = 0
    SetCaption __UI_NewID, "Forget selected"
    Control(__UI_NewID).CanHaveFocus = True

    __UI_NewID = __UI_NewControl(__UI_Type_Button, "UrlOK", 80, 30, 372, 136, __UI_GetID("UrlFR"))
    __UI_RegisterResult = 0
    SetCaption __UI_NewID, "Open"
    Control(__UI_NewID).CanHaveFocus = True

    __UI_NewID = __UI_NewControl(__UI_Type_Button, "UrlCancel", 80, 30, 460, 136, __UI_GetID("UrlFR"))
    __UI_RegisterResult = 0
    SetCaption __UI_NewID, "Cancel"
    Control(__UI_NewID).CanHaveFocus = True

END SUB

SUB __UI_AssignIDs
    PlayerIF = __UI_GetID("PlayerIF")
    mnuFile = __UI_GetID("mnuFile")
    mnuOpen = __UI_GetID("mnuOpen")
    mnuOpenURL = __UI_GetID("mnuOpenURL")
    UrlFR = __UI_GetID("UrlFR")
    UrlLB1 = __UI_GetID("UrlLB1")
    UrlLB2 = __UI_GetID("UrlLB2")
    UrlLB3 = __UI_GetID("UrlLB3")
    UrlLB4 = __UI_GetID("UrlLB4")
    UrlDD = __UI_GetID("UrlDD")
    UrlTB = __UI_GetID("UrlTB")
    UrlDel = __UI_GetID("UrlDel")
    UrlOK = __UI_GetID("UrlOK")
    UrlCancel = __UI_GetID("UrlCancel")
    mnuWritePrg = __UI_GetID("mnuWritePrg")
    mnuRemBM = __UI_GetID("mnuRemBM")
    mnuExit = __UI_GetID("mnuExit")
    mnuPlay = __UI_GetID("mnuPlay")
    mnuPlayPause = __UI_GetID("mnuPlayPause")
    mnuStop = __UI_GetID("mnuStop")
    mnuRew = __UI_GetID("mnuRew")
    mnuFF = __UI_GetID("mnuFF")
    mnuPrev = __UI_GetID("mnuPrev")
    mnuNext = __UI_GetID("mnuNext")
    mnuLoop = __UI_GetID("mnuLoop")
    mnuView = __UI_GetID("mnuView")
    mnuInfo = __UI_GetID("mnuInfo")
    mnuZoom = __UI_GetID("mnuZoom")
    mnuFull = __UI_GetID("mnuFull")
    mnuMute = __UI_GetID("mnuMute")
    mnuVideo = __UI_GetID("mnuVideo")
    mnuFpsUp = __UI_GetID("mnuFpsUp")
    mnuFpsDn = __UI_GetID("mnuFpsDn")
    mnuFpsReset = __UI_GetID("mnuFpsReset")
    mnuHelp = __UI_GetID("mnuHelp")
    mnuAbout = __UI_GetID("mnuAbout")
    VideoPB = __UI_GetID("VideoPB")
    InfoPB = __UI_GetID("InfoPB")
    CtlFR = __UI_GetID("CtlFR")
    TimeLB = __UI_GetID("TimeLB")
    SeekSL = __UI_GetID("SeekSL")
    TotLB = __UI_GetID("TotLB")
    OpenBtn = __UI_GetID("OpenBtn")
    InfoBtn = __UI_GetID("InfoBtn")
    PrevBtn = __UI_GetID("PrevBtn")
    RewBtn = __UI_GetID("RewBtn")
    PlayBtn = __UI_GetID("PlayBtn")
    StopBtn = __UI_GetID("StopBtn")
    FFBtn = __UI_GetID("FFBtn")
    NextBtn = __UI_GetID("NextBtn")
    FullBtn = __UI_GetID("FullBtn")
    MuteBtn = __UI_GetID("MuteBtn")
    VolSL = __UI_GetID("VolSL")
END SUB
