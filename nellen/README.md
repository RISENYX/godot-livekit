# The build that NELLEN uses

The code is upstream's, unchanged. This folder only packs it: `nellen/pack.sh <parts> <version> <zip>` puts the forms for Linux, Windows and the web into one addon with its licences. `<parts>` holds one folder for each platform, with the `bin/` that `./build.sh <platform>` made.

- Linux: built on Ubuntu 22.04, so it runs on systems with glibc 2.35 or newer.
- Windows: built with Visual C++. `msvcp140.dll`, `vcruntime140.dll` and `vcruntime140_1.dll` of Microsoft's redistributable lie beside it.
- Web: built with Emscripten 4.0.20. It must be the version that Godot itself was built with; its browser console says which (4.0.20 for Godot 4.7.2, although its build files name 4.0.11).

GitHub Actions are switched off in this repository.
