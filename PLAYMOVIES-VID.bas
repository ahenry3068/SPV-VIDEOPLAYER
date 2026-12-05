 $ExeIcon:'./video-cam.ico'
$Let CHECK_ERRORS = FALSE
'---------------------------------------------------------------------------------
' X16 Movie Player  -  InForm edition
' Plays X16 SPV videos, Tandy 1000 TVD videos, WildBits K2 .vid videos (and standard videos through VLC 3.x).
' Same name and command line as the original player:
'     PLAYMOVIES-VID [-PLAY] file [file ...]
'---------------------------------------------------------------------------------
Option _Explicit

$Embed:'./VIDPLAY-TEMPLATE.PRG','x16player'
$Embed:'./InForm/resources/NotoMono-Regular.ttf','monofont'
$Embed:'./video-cam.ico','camicon'

' the taskbar / window icon (loaded and set before the form starts)
Dim Shared AppIcon As Long
AppIcon = _LoadImage(_Embedded$("camicon"), 32, "MEMORY")
If AppIcon < -1 Then _Icon AppIcon

': Controls' IDs ------------------------------------------------------------------
'$Include:'PL_IDS.BI'

': The video libraries (must be first: they hold a DECLARE LIBRARY block) ----------
'$Include:'VID-HANDLES.BM'
'$Include:'FILEPATHS.BM'
'$Include:'PL_ENGINE.BM'

': External modules: ---------------------------------------------------------------
'$Include:'InForm/InForm.bi'
'$Include:'PlayerIF.frm'

': The program ----------------------------------------------------------------------
'$Include:'PL_UI.BM'
'$Include:'PL_EVENTS.BM'

'$Include:'InForm/InForm.ui'

TVDFILTER 2000


