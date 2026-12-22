 $ExeIcon:'./video-cam.ico'
$Let CHECK_ERRORS = FALSE
'---------------------------------------------------------------------------------
' X16 Movie Player  -  InForm edition
' Plays X16 SPV videos, Tandy 1000 TVD videos, WildBits K2 .vid videos, MEGA65 Juggle65 .JGL videos
' (and standard videos through VLC 3.x).
' Same name and command line as the original player:
'     PLAYMOVIES-VID [-PLAY] file [file ...]
'---------------------------------------------------------------------------------
Option _Explicit

$Embed:'./VIDPLAY-TEMPLATE.PRG','x16player'
' the other platforms' players for File > Write platform player
$Embed:'./PLAYSPV.EXE','dosplayer'
$Embed:'./PLAYVSPV.EXE','vesaplayer'
$Embed:'./TPLAY.EXE','tandyplayer'
' the WildBits K2 video player template: SprySloth's MMU-window player (github.com/cmassat/wildbits-mmu-video-player),
' built from TRYK2/K2PLAYER-MMU ("sh build-k2.sh template"); the name goes into its K2NAME64 slot
$Embed:'./K2PLAY-TEMPLATE.PGZ','k2player'
$Embed:'./R88PLAY.R88','r88player'
$Embed:'./AMIPLAY-TEMPLATE','amiplayer'
' the MEGA65 Juggle65 players (Tiwaz, MIT, see LICENSE-JUGGLE65.txt): Lossless and Cinema
$Embed:'./JUGGLE65-PLAYER.PRG','m65player'
$Embed:'./JUGGLE65-PLAYERCB.PRG','m65playercb'
$Embed:'./InForm/resources/NotoMono-Regular.ttf','monofont'
$Embed:'./video-cam.ico','camicon'

' the taskbar / window icon (loaded and set before the form starts)
Dim Shared AppIcon As Long
AppIcon = _LoadImage(_Embedded$("camicon"), 32, "MEMORY")
If AppIcon < -1 Then _Icon AppIcon

': Controls' IDs ------------------------------------------------------------------
'$Include:'PL_IDS.BI'

': C's fopen / fclose, to find out whether a file can be written without a QB64 error (PL_CanWrite)
Declare CustomType Library
    Function PL_fopen%& Alias "fopen" (path As String, mode As String)
    Function PL_fclose& Alias "fclose" (ByVal f As _Offset)
End Declare

': The video libraries (must be first: they hold a DECLARE LIBRARY block) ----------
'$Include:'VID-HANDLES.BM'
'$Include:'R88-HANDLES.BM'
'$Include:'ZXN-HANDLES.BM'
'$Include:'PL_VIDEO.BM'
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


