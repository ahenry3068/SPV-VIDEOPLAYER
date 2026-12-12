# VLC-HANDLES and VID-HANDLES Guide

Two include files that follow the same handle-based convention as `SPV-HANDLES.BM`:

| File | What it is |
|---|---|
| `VLC-HANDLES.BM` | Plays any standard video (MP4, MKV, AVI, WebM, MOV, streams) through libvlc 3.x. Commands are named `VLCOPEN`, `VLCPLAY`, `VLCVOL` and so on. |
| `VID-HANDLES.BM` | Wrapper. `VIDOPEN` looks at the file and picks the library (SPV, Tandy TVD, WildBits K2, MEGA65 JGL or VLC); every other `VID...` command calls the right one. A program needs only the `VID...` commands. |
| `qbvlc.h` | The C code behind the VLC library (Windows and Linux). |
| `VID-DEMO.BAS` | Example that plays any of them (`VID-DEMO file`). |


---

## 1. Quick start (wrapper)

```basic
'$INCLUDE:'VID-HANDLES.BM'

DIM v AS LONG, T1 AS LONG

SCREEN _NEWIMAGE(1280, 720, 32)
T1 = _FREETIMER
ON TIMER(T1, VID_TICK_SECONDS) VIDTICK
TIMER(T1) ON

v = VIDOPEN("movie.mp4")          ' or "movie.spv", or a URL
IF v = 0 THEN PRINT VIDERROR$: END

VIDLOOP v
DO
    _PUTIMAGE , VIDIMAGE(v)
    _DISPLAY
    _LIMIT 120
LOOP UNTIL INKEY$ = CHR$(27)

VIDCLOSEALL
END
```

Put the single `$INCLUDE` at the top. It pulls in all five libraries. Do not also include `VLC-HANDLES.BM`, `SPV-HANDLES.BM`, `TVD-HANDLES.BM`, `K2-HANDLES.BM` or `JGL-HANDLES.BM`.

The two timer lines are needed for the retro formats (SPV, TVD, K2 and JGL). They do no harm if you only ever play VLC videos.

---

## 2. Command reference

The VLC library and the wrapper have the same commands as SPV, with the prefix changed. Handles are `LONG`; seconds and volume are `SINGLE`.

| QB64 sound | SPV | VLC | Wrapper |
|---|---|---|---|
| `_SNDOPEN(f$)` | `SPVOPEN(f$)` | `VLCOPEN(f$)` | `VIDOPEN(f$)` |
| `_SNDPLAY h&` | `SPVPLAY` | `VLCPLAY` | `VIDPLAY` |
| `_SNDLOOP h&` | `SPVLOOP` | `VLCLOOP` | `VIDLOOP` |
| `_SNDPAUSE h&` | `SPVPAUSE` | `VLCPAUSE` | `VIDPAUSE` |
| `_SNDSTOP h&` | `SPVSTOP` | `VLCSTOP` | `VIDSTOP` |
| `_SNDPLAYING(h&)` | `SPVPLAYING` | `VLCPLAYING` | `VIDPLAYING` |
| `_SNDPAUSED(h&)` | `SPVPAUSED` | `VLCPAUSED` | `VIDPAUSED` |
| `_SNDLEN(h&)` | `SPVLEN` | `VLCLEN` | `VIDLEN` |
| `_SNDGETPOS(h&)` | `SPVGETPOS` | `VLCGETPOS` | `VIDGETPOS` |
| `_SNDSETPOS h&, s!` | `SPVSETPOS` | `VLCSETPOS` | `VIDSETPOS` |
| `_SNDVOL h&, v!` | `SPVVOL` | `VLCVOL` | `VIDVOL` |
| `_SNDLIMIT h&, s!` | `SPVLIMIT` | `VLCLIMIT` | `VIDLIMIT` |
| `_SNDCLOSE h&` | `SPVCLOSE` | `VLCCLOSE` | `VIDCLOSE` |
| | `SPVCLOSEALL` | `VLCCLOSEALL` | `VIDCLOSEALL` |
| | `SPVIMAGE&` | `VLCIMAGE&` | `VIDIMAGE&` |
| | `SPVNEWFRAME%` | `VLCNEWFRAME%` | `VIDNEWFRAME%` |
| | `SPVWIDTH&` `SPVHEIGHT&` | `VLCWIDTH&` `VLCHEIGHT&` | `VIDWIDTH&` `VIDHEIGHT&` |
| | `SPVFPS#` | `VLCFPS#` | `VIDFPS#` |
| | `SPVFRAMES&` `SPVFRAME&` | `VLCFRAMES&` `VLCFRAME&` | `VIDFRAMES&` `VIDFRAME&` |
| | `SPVERROR$` | `VLCERROR$` | `VIDERROR$` |
| | `SPVHINT$` | `VLCHINT$` | `VIDHINT$` |
| | `SPVASPECT#` | `VLCASPECT#` | `VIDASPECT#` |
| | `SPVCROPX&` `SPVCROPW&` | `VLCCROPX&` `VLCCROPW&` | `VIDCROPX&` `VIDCROPW&` |
| | (draw it yourself) | (draw it yourself) | `VIDPUT h&, x1, y1, x2, y2` |
| | `SPVTICK` | `VLCTICK` (optional) | `VIDTICK` |

Wrapper extras: `VIDTYPE%(h&)` returns `VID_TYPE_SPV` (1), `VID_TYPE_VLC` (2), `VID_TYPE_TVD` (3), `VID_TYPE_K2` (4) or `VID_TYPE_JGL` (5). The constant `VID_TICK_SECONDS` equals `SPV_TICK_SECONDS`.

`VIDGETINFO h&, Info AS VIDINFO` fills a record describing the video: size, frames, frame rate, length, sound and so on. Its text fields describe it in words, for showing to a user; each is blank where the format has no such thing, so `_TRIM$` them before use:

| Field | Holds |
|---|---|
| `Codec` | Picture coding: `JPEG` or `WebP` (compressed SPV), `F256BMV1` (K2), `Cinema` or `Lossless` (MEGA65) |
| `Title` | The title stored in the file (MEGA65) |
| `AudioDesc` | The sound in words, e.g. `22050 Hz ADPCM mono` (MEGA65) or `MP3 128 kbps, 48000 Hz` (K2) |
| `TVStd` | `PAL` or `NTSC` when the file is made for one (MEGA65) |

Behavior matches the SPV guide: `VIDOPEN` leaves the video stopped on its first frame; `VIDPLAY`/`VIDLOOP` start it; `VIDSTOP` rewinds; `VIDPLAY` after `VIDLOOP` turns looping off; a limit combined with a loop restarts at the start. `VIDOPEN` returns 0 on failure and `VIDERROR$` says why.

---

## 3. How the wrapper chooses a library

`VIDOPEN` checks the file, in this order:

1. A name containing `://` (a URL) goes to VLC.
2. A file whose first four bytes are `SPRV` goes to SPV, `TVD1` to TVD, `F256` to K2 and `JUGL` to JGL.
3. A name ending in `.SPV` or `.TVD` goes to that library even if the header check failed, so you get its own error message ("Not an SPV video file").
4. Everything else goes to VLC.

The wrapper hands out its own handle numbers (1 to `VID_MAX_VIDEOS`), so handles from different libraries never collide.

---

## 4. Differences from SPV you should know about

**No timer.** VLC decodes and plays audio on its own threads. Nothing has to run on `ON TIMER`, and nothing calls back into BASIC.

**Image updates happen when you ask.** `VLCIMAGE`, `VLCNEWFRAME`, `VLCPLAYING`, `VLCPAUSED` and `VLCGETPOS` each pull the newest frame into the image and check loop, limit and end-of-video rules. Any normal draw loop calls one of them every pass. If a loop never does, call `VLCTICK` from the loop (never from an `ON TIMER` handler).

**`VLCOPEN` waits briefly.** It starts VLC, waits for the first frame (normally well under a second; up to 10 seconds for a slow stream), parks on that frame, and returns. This is how it knows the width and height up front.

**A faster first open.** The first `VLCOPEN` also starts libvlc, which loads VLC's plugin list. That normally takes a few hundred ms, but several seconds when VLC's plugin cache (`plugins.dat`) is stale and every plugin has to be scanned again. Three optional helpers:

| Command | What it does |
|---|---|
| `VLCPREWARM` | Starts libvlc on a background thread and returns at once. Call it early (before a title screen, at program start); the first `VLCOPEN` then only waits for whatever start-up is left. Harmless to call twice. |
| `VLCCACHE ms&` | Input caching for the videos opened from now on, in milliseconds. 0 (the default) keeps VLC's own: 300 ms for files, 1000 ms for network streams. Less starts sooner, but a slow disk or network may stutter. |
| `VLCTIMING$` | Where the last `VLCOPEN` spent its time: `libvlc start ... ms, open ... ms, first frame ... ms, park ... ms, total ... ms`. "(prewarmed)" means the background start was still running when the video was opened. |

`VLCOPEN` parks on the first frame VLC delivers. It only seeks back to 0:00 when a local file has already played on past 40 ms; a network stream never seeks back (that would be a new HTTP request).

**Diagnostic log.** With the environment variable `QBVLC_LOG` set to a file name, every message VLC sends is written to that file with the milliseconds since libvlc started, plus markers for each open and its first video frame. Use it to see where a slow open spends its time (name look-up, TLS, redirects, buffering). Leave the variable unset for normal use.

**Volume.** `VLCVOL` takes 0 to 1 like SPV, and also accepts up to 2 (200%).

**Looping.** `VLCLOOP` seeks back a moment before the end, so there is normally no gap. If VLC reaches the end first, the library restarts it, which can leave a short pause.

**Frames and FPS.** VLC does not give an exact frame count. `VLCFPS` uses VLC's value, or an estimate while playing. `VLCFRAMES` and `VLCFRAME` are length and position multiplied by that rate, so treat them as approximate.

**Image handle.** `VLCIMAGE` is a 32-bit image the library owns, never free it. It stays the same handle unless the video changes size mid-stream.

**Limits.** Up to 8 VLC videos at once.

---

## Aspect ratio and cropping (SPV hint byte)

SPV videos were made for the Commander X16, which scales the bitmap in hardware. The header `HINT` byte says what shape the picture should have when played, which is not always the shape of the bitmap:

| Hint | Playback aspect | Picture inside the bitmap |
|---|---|---|
| `N` | 4:3 | whole bitmap |
| `W` | 16:9 | whole bitmap |
| `T` | 9:16 | whole bitmap |
| `K` | 9:16 | only the middle 270 of a 320 wide bitmap (black bars either side) |
| other | bitmap width / height | whole bitmap |

`SPVWIDTH` and `SPVHEIGHT` still report the real bitmap size. The new commands tell you how to show it:

- `VIDASPECT#(h&)`: display aspect ratio (width / height) of the picture.
- `VIDCROPX&(h&)`, `VIDCROPW&(h&)`: where the picture sits inside `VIDIMAGE` (top is 0, height is `VIDHEIGHT`). For `K` this is x = 25, width = 270 on a 320 wide bitmap; for everything else it is the whole width.
- `VIDPUT h&, x1, y1, x2, y2`: does the whole job. It crops, scales to the correct aspect ratio, centers inside the box, and draws onto the current `_DEST`. Clear the box first if you want black bars.

```basic
CLS
VIDPUT v, 0, 0, _WIDTH - 1, _HEIGHT - 1
_DISPLAY
```

Use `VIDPUT` instead of `_PUTIMAGE , VIDIMAGE(v)`. Standard (VLC) videos are drawn at their own width/height ratio, so one draw call works for both kinds. SPV bitmap videos are scaled crisp; MJPG and VLC videos are scaled smooth.

`K` assumes the 270 wide picture is centered. The two numbers are constants (`SPV_K_BMP_W`, `SPV_K_SIG_W`) at the top of `SPV-ASPECT.BM`.

---

## 5. Requirements and build

No linker flags and no VLC SDK. libvlc is loaded at run time.

- Keep `qbvlc.h`, `VLC-HANDLES.BM`, `SPV-HANDLES.BM`, `SPV-ASPECT.BM`, `SPV-EXTRA.BM`, `TVD-HANDLES.BM`, `K2-HANDLES.BM`, `JGL-HANDLES.BM` and `VID-HANDLES.BM` in the same folder as your program.
- **Windows:** install VLC 3.x. Its bitness must match QB64-PE. The library finds an installed VLC automatically, or you can put `libvlc.dll`, `libvlccore.dll` and the `plugins` folder next to your `.exe`.
- **Linux:** the VLC runtime, for example `sudo apt install libvlc5 vlc-plugin-base`.
- VLC 4.x is not supported.
- Keep file paths plain ASCII (VLC expects UTF-8).

---

## 6. Rules to remember

1. Start the timer before you play a retro video (SPV, TVD, K2, JGL). VLC videos do not need it.
2. Pass `LONG` handles and `SINGLE` seconds/volume.
3. Never `_FREEIMAGE` an image returned by `VIDIMAGE`.
4. Don't use a handle after closing it.
5. Call `VIDCLOSEALL` before `END`. For VLC this also shuts libvlc down cleanly.
6. Don't call library commands from inside your own `ON TIMER` handler.

---

## 7. Troubleshooting

**`libvlc could not be loaded`.** VLC is not installed, or its bitness differs from QB64-PE.

**`Timed out waiting for the first video frame`.** The file has no video, or the network stream was too slow.

**A compile error on `Declare Library`.** The VLC file contains the `Declare Library` block and must come first. If you include libraries by hand instead of using the wrapper, include `VLC-HANDLES.BM` before `SPV-HANDLES.BM`.

**Looping or limits not working.** Make sure your loop calls `VIDIMAGE`, `VIDNEWFRAME` or `VIDPLAYING` every pass.

**Audio from an SPV video breaks up.** That is the SPV timer; see `SPVHANDLES.MD`.
