# License

## This project: MIT No Attribution (MIT-0)

Copyright 2026 Anthony W. Henry

Permission is hereby granted, free of charge, to any person obtaining a copy of
this software and associated documentation files (the "Software"), to deal in
the Software without restriction, including without limitation the rights to
use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies
of the Software, and to permit persons to whom the Software is furnished to do
so.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.

This covers the X16 Movie Player source code (including the `SPV-HANDLES`, `TVD-HANDLES`,
`VLC-HANDLES` and `VID-HANDLES` libraries and `qbvlc.h`), the X16 player
template, the tests and the test video. It does not cover the third-party components below.

## Third-party components

| Component | Where | License |
|---|---|---|
| **InForm-PE** GUI library, Copyright (c) 2026 QB64 Phoenix Edition Team, (c) 2023 George McGinn, (c) 2022 Fellippe Heitor | `InForm/` (compiled into the player) | MIT. Full text in `InForm/LICENSE-InForm-PE.txt`. Keep it with any copy of InForm. The repository's `InForm.ui` has a small local patch |
| **Noto Mono** (`InForm/resources/NotoMono-Regular.ttf`), Google | Embedded in the player | SIL Open Font License 1.1. Text in `InForm/resources/LICENSE_OFL.txt` |
| **Player icon** (`video-cam.ico`), from pixabay.com | Window and program icon (embedded) | Pixabay Content License (<https://pixabay.com/service/license-summary/>). Used as part of the program, not as a stand-alone file |
| **QB64-PE runtime** | Inside every compiled program | MIT style. The compiler writes the text to `<program>.license.txt`; ship it with released builds |
| **tinyfiledialogs** | Inside the QB64-PE runtime | zlib. Same license file as above |
| **VLC (libvlc 3.x)** | Not included. Installed by the user and loaded at run time by `qbvlc.h` | LGPL 2.1 or later |
