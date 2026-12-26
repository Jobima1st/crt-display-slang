# Credits

License: GNU GPL, version 2 or later (see LICENSE), for everything except
resswitch-glitch.slang, which is GPL version 3 or later. Because the presets use
it, the package as a whole is distributed under GPL version 3 or later
(https://www.gnu.org/licenses/gpl-3.0.txt).

## Original authors

* **Laurent de Soras** (Firesledge / cretindesalpes): crt\_display v1.0, the
AviSynth script this shader is ported from. His works page (https://ldesoras.fr/prod.html)
releases the files of that section as CC0 unless a file says otherwise.
* **realfinder** (AVS-Stuff repository): source of the AVS+ high bit depth version used.
The script does not name the author of that update.
* **cgwg, Themaister and DOLLS**: phosphor persistence method (crt-geom-deluxe, as
found in libretro slang-shaders). Copyright (C) 2010-2016, GPL v2 or later.
Used in persist.slang and persist-mix.slang.
* **Antonio Orefice (kokoko3k)**: crt-resswitch-glitch-koko, Copyright (C) 2024,
GPL v3 or later. Adapted in resswitch-glitch.slang.
* **David Hoskins**: hash function from "Hash without Sine" (MIT, below).

## Ideas only, no code copied

* **guest(r)**: raster bloom (crt-guest-advanced, raster\_bloom in slang-shaders).
* **Antonio Orefice (kokoko3k)**: crt-black\_crush-koko.

## claude assessment

The slang port, flyback effects, electron gun smear, screen shape, interlacing,
and the video signal stage (RAW to RF, NTSC, PAL, SECAM) done by Jobima using claude. 

## MIT license (hash function)

Copyright (c) 2014 David Hoskins

Permission is hereby granted, free of charge, to any person obtaining a copy of this
software and associated documentation files (the "Software"), to deal in the Software
without restriction, including without limitation the rights to use, copy, modify,
merge, publish, distribute, sublicense, and/or sell copies of the Software, and to
permit persons to whom the Software is furnished to do so, subject to the following
conditions:

The above copyright notice and this permission notice shall be included in all copies
or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED,
INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A
PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT
HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF
CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE
OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.

