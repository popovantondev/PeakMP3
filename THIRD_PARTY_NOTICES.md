# Third-party components

PeakMP3 starts FFmpeg as a separate process; no FFmpeg library is linked into the application.

- `ffmpeg.exe`: FFmpeg 5.1.6 minimal x86 (LGPL 2.1 or later) with LAME 3.100 (LGPL), built with llvm-mingw 20240619. GPL, version3 and nonfree parts are not enabled. License texts are in the `licenses` folder; unmodified sources, the build script, exact configuration and hashes are in `PeakMP3-0.16.1-FFmpeg-Sources.zip` of the [same release](https://github.com/popovantondev/PeakMP3/releases/tag/v0.16.1).
- Roboto Condensed website font: SIL Open Font License 1.1, [license](assets/site/fonts/OFL.txt).
- Three music excerpts by Kevin MacLeod (incompetech.com): CC BY 4.0. Trimming, PeakMP3 processing and MP3 encoding are disclosed in [music/CREDITS.md](music/CREDITS.md). The application’s source terms do not restrict these music files.
