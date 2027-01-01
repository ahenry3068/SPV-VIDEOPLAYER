# SPV Video Player (X16 Movie Player)

**A desktop player for SPV videos made by the X16 Movie Maker, that also plays ordinary video files through VLC.**
Version 2.5 · MIT-0 licensed · by Anthony W. Henry

`PLAYMOVIES-VID` plays every kind of **SPV** video the
[X16 Movie Maker](https://github.com/ahenry3068/X16-MOVIEMAKER) makes (Commander X16,
MS-DOS, Amiga and desktop-only), so you can watch them on a PC without an X16 or an
emulator. It is written in [QB64-PE](https://github.com/QB64-Phoenix-Edition/QB64pe),
with a graphical window built with InForm-PE.

## Using it

```
PLAYMOVIES-VID [-PLAY] file [file ...]
```

- Plays **SPV** videos of every type the Maker makes: X16 sprite and bitmap, high bandwidth,
  MS-DOS (13h, Mode X, 16 color, VESA 640 x 480 / 800 x 600), Amiga, and the desktop-only MJPG, WebP and PNG videos.
- Plays **TVD** videos for the Tandy 1000 (160 x 150 up to 160 x 200, 16 colours, `TVD-HANDLES.BM`).
- Plays **WildBits K2** `.vid` videos (F256BMV1: hi-res 320 x 176 at 12 fps or lo-res 320 x 132 at 15 fps,
  255 colours, MP3 sound, `K2-HANDLES.BM`), as made by the Maker's WildBits K2 output and SprySloth's `convert.py`
  ([wildbits-mmu-video-player](https://github.com/cmassat/wildbits-mmu-video-player), by SprySloth).
- Plays **MEGA65 Juggle65** `.JGL` videos (320 x 200, 256 colours, Lossless or Cinema, PCM or ADPCM sound,
  `JGL-HANDLES.BM`), as made by the Maker's MEGA65 output and Tiwaz's `juggle65`
  ([Juggle65](https://github.com/TiwazM/Juggle65), MIT, by Tiwaz). SID tunes in a stream are not played.
- Plays **MiSTer** `.DAT` movies (R88MOVIE: 320 x 240 or letterboxed, 255 colours a frame, PCM sound,
  `R88-HANDLES.BM`) for SlithyMatt's MiSTeRocket core, as made by the Maker's MiSTer output
  ([ROCKET88-MOVIEPLAYER](https://github.com/ahenry3068/ROCKET88-MOVIEPLAYER)).
- Plays **ZX Spectrum Next** `.VID` videos, all six formats of the `.playvid` dot command by Allen Albright
  (aralbrec, part of NextZXOS): 320 x 240 or 256 x 240 at 16.7 fps with stereo sound, 256 x 192 at 25 fps
  with mono, palette a frame or Layer 2's fixed colours (`ZXN-HANDLES.BM`), as made by the Maker's ZX
  Spectrum Next output, its `nextvid.py` and em00k's MakeVid. The info screen shows the `.playvid` command.
- Plays ordinary video files (MP4, MKV, AVI, WebM, MOV, streams) through **VLC 3.x**.
- Several files make a play list (Previous / Next).
- Window with a menu bar, seek slider with elapsed and total time, buttons for Open, Info,
  previous / back 10 s / Play-Pause / Stop / forward 10 s / next, full screen, mute and volume.
- **Information page** with the file details (type, size, frame rate, audio, aspect) and a small live picture.
- **Bookmarks:** stop in the middle and the next play resumes there (`.MARK` files for SPV,
  the same format the X16 player uses).
- **File > Write platform player** writes the stand-alone player of the open video's own platform next to it
  (the item's name says which, and it is greyed out for desktop-only videos, VLC files and addresses):
  - Commander X16 SPV: `MOVIE.PRG`
  - MS-DOS VGA SPV (VTYPE 86/88): `PLAYSPV.EXE` + `MOVIE.BAT`; VESA SPV (VTYPE 87): `PLAYVSPV.EXE` + `MOVIE.BAT`
  - Tandy 1000 TVD: `TPLAY.EXE` + `MOVIE.BAT` (the MS-DOS and Tandy players need an 8.3 video name)
  - WildBits K2 .vid: `MOVIE.pgz` (25 MHz SD core); the K2 player is SprySloth's MMU-window player
    ([wildbits-mmu-video-player](https://github.com/cmassat/wildbits-mmu-video-player))
  - Amiga SPV (VTYPE 199): `MOVIE`, a Shell program (Kickstart 2.0+) that plays `MOVIE.SPV` from its own folder;
    the name must fit an Amiga disk (30 characters)
  - MEGA65 Juggle65 .JGL: `MOVIE.PRG`, Tiwaz's player (Lossless or Cinema, chosen by the video) with the video's
    name in it, exactly as `juggle65` writes it (plain ASCII name, up to 62 characters; see `LICENSE-JUGGLE65.txt`)
- Keys: Space play/pause, Left/Right seek, Up/Down volume, M mute, F full screen, Z zoom,
  I information (I again, Esc, the Video button or a click on the playing picture goes back to the full picture), O open, PgUp/PgDn previous/next, U/D/R frame rate up/down/reset (SPV), Esc leaves full screen, stops, and quits.

The player's library code (`VID-HANDLES.BM` and the SPV, TVD, K2, JGL and VLC libraries it
includes) is handle-based and can be included in your own QB64-PE programs. The player itself
uses only the `VID...` commands, so it works as an example for every format.
See `SPVHANDLES.MD` and `VLC-VID-GUIDE.MD`. VLC is loaded at run time, so no VLC SDK is needed.

## Requirements

- [QB64-PE](https://github.com/QB64-Phoenix-Edition/QB64pe) 4.5 or newer, to build.
- For ordinary video files: the **VLC 3.x** runtime (its bitness must match the QB64-PE
  build; VLC 4.x is not supported). SPV videos do not need VLC.

## Build

1. Open `PLAYMOVIES-VID.bas` in the QB64-PE IDE and compile, or from the command line:
   `qb64pe -x PLAYMOVIES-VID.bas`.
2. Use the `InForm/` folder from this repository: it holds a small patch to `InForm.ui` and
   should not be replaced by a stock InForm.

`tests85/` and `tests88/` hold small generators (`mk85.py`) and test programs for the
MS-DOS video types, and `tests88/T88B4.SPV` is a generated 16 color test video.

## The SPV format in brief

An SPV file starts with a header (ID `SPRV`, video type, bits per pixel, frame rate,
sizes, frame count, screen hint and other fields), followed by the frames. Each
frame holds the picture (sprite or bitmap data), usually a palette, and an audio chunk
sized so that audio and video stay in step. The video type number says what the
file is: X16 sprite or bitmap video (standard or sector aligned "high bandwidth"),
desktop video, MS-DOS video, Amiga video. A screen hint (4:3, 16:9, tall, or an exact
aspect ratio) tells a player how to shape the picture. The full definition, with
all video types, the header layout and the audio rate formulas, is in the VIDKIT repository.

## Related repositories

- **[X16-MOVIEMAKER](https://github.com/ahenry3068/X16-MOVIEMAKER):** the X16 Movie Maker, which makes SPV videos.
- **[VIDKIT](https://github.com/ahenry3068/VIDKIT):** the X16 library that plays SPV videos, and the full SPV format documentation.
- **[MSDOS-SPV-PLAYER](https://github.com/ahenry3068/MSDOS-SPV-PLAYER):** PLAYSPV, the MS-DOS player for VGA / Mode X videos.

## Status

Developed and compile-checked on Linux with QB64-PE. Windows builds use the same code but
have not been tested yet.

## License

MIT-0 (MIT No Attribution) for the code in this repository. Third-party components keep their
own licenses. See `LICENSE.md`.
