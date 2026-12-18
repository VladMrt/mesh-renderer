# Renderer
 
A small software rendering engine in C++17. It draws pixels into a window through [MiniFB](https://github.com/emoon/minifb), which CMake downloads for you on the first build. You don't install any libraries by hand.
 
Works on **Windows 10/11**, **Linux** (any distro, X11 or XWayland) and **macOS**.
 
---
 
## Quick start (if you already have a compiler, CMake and Git)
 
```bash
git clone <this-repo-url> renderer
cd renderer
cmake -S . -B build
cmake --build build --config Release
```
 
Run it:
 
| OS | Command |
|---|---|
| Linux / macOS | `./build/renderer` |
| Windows | `build\Release\renderer.exe` |
 
If any of those commands fail, follow the setup steps for your OS below.
 
---
 
## Windows 10 / 11
 
### 1. Install the tools (one time only)
 
Open **PowerShell** and run:
 
```powershell
winget install Kitware.CMake
winget install Git.Git
winget install Microsoft.VisualStudio.2022.BuildTools --override "--quiet --wait --add Microsoft.VisualStudio.Workload.VCTools --includeRecommended"
```
 
> Without `winget`, install these by hand:
> - CMake: https://cmake.org/download/ (tick *"Add CMake to PATH"*)
> - Git: https://git-scm.com/download/win
> - Visual Studio 2022 Community or Build Tools: https://visualstudio.microsoft.com/downloads/ with the **"Desktop development with C++"** workload selected
 
**Close and reopen** PowerShell so the new tools are on your PATH.
 
### 2. Build
 
```powershell
cd path\to\renderer
cmake -S . -B build
cmake --build build --config Release
```
 
### 3. Run
 
```powershell
build\Release\renderer.exe
```
 
---
 
## Linux (any distro)
 
### 1. Install the tools (one time only)
 
Pick the command for your distro:
 
**Debian / Ubuntu / Mint / Pop!_OS**
```bash
sudo apt update
sudo apt install build-essential cmake git libx11-dev libxkbcommon-dev libgl1-mesa-dev
```
 
**Fedora / RHEL / CentOS Stream**
```bash
sudo dnf install gcc-c++ make cmake git libX11-devel libxkbcommon-devel mesa-libGL-devel
```
 
**Arch / Manjaro / EndeavourOS**
```bash
sudo pacman -S --needed base-devel cmake git libx11 libxkbcommon mesa
```
 
**openSUSE**
```bash
sudo zypper install gcc-c++ make cmake git libX11-devel libxkbcommon-devel Mesa-libGL-devel
```
 
### 2. Build
 
```bash
cd path/to/renderer
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build
```
 
### 3. Run
 
```bash
./build/renderer
```
 
---
 
## macOS
 
### 1. Install the tools (one time only)
 
Install Apple's command-line developer tools (compiler + Git):
 
```bash
xcode-select --install
```
 
Install CMake. The easiest way is [Homebrew](https://brew.sh):
 
```bash
brew install cmake
```
 
> Without Homebrew, download the `.dmg` from https://cmake.org/download/, drag CMake to Applications, then run
> `sudo "/Applications/CMake.app/Contents/bin/cmake-gui" --install` so the `cmake` command is available.
 
### 2. Build
 
```bash
cd path/to/renderer
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build
```
 
### 3. Run
 
```bash
./build/renderer
```
 
---
 
## Rebuilding after you change code
 
You only need to configure once. After editing source files, run:
 
```bash
cmake --build build            # add --config Release on Windows
```
 
If you change `CMakeLists.txt`, or something odd happens, start clean:
 
```bash
rm -rf build                   # Windows PowerShell: Remove-Item -Recurse -Force build
cmake -S . -B build
cmake --build build
```
 
---
 
## Using an IDE (optional)
 
These IDEs open the folder directly and build it for you:
 
- **Visual Studio 2022**: *File → Open → Folder…*, pick a target, press ▶
- **CLion**: *Open* the folder, press ▶
- **VS Code**: install the *CMake Tools* extension, open the folder, click **Build** in the status bar
 
---
 
## Troubleshooting
 
| Problem | Fix |
|---|---|
| `cmake: command not found` / `'cmake' is not recognized` | CMake isn't on your PATH. Reopen the terminal, or reinstall with the PATH option ticked. |
| `OpenGL development files not found` (Linux) | Install the Mesa GL package from the Linux step above, then `rm -rf build` and rebuild. |
| `X11/Xlib.h: No such file` (Linux) | Install `libx11-dev` / `libX11-devel`, then rebuild from clean. |
| `No CMAKE_CXX_COMPILER could be found` | Install the compiler: Build Tools (Windows), `xcode-select --install` (macOS), `build-essential` or equivalent (Linux). |
| First configure hangs or fails while fetching MiniFB | It needs internet and Git once. Check your connection and that `git --version` works. |
| Window doesn't open on Linux under Wayland | Make sure XWayland is running (it is by default on GNOME/KDE). |
| Windows: exe not found in `build\Release` | You built Debug. Look in `build\Debug\` or rebuild with `--config Release`. |
 
---
 
## Project layout
 
```
renderer/
├── CMakeLists.txt   # build script (downloads MiniFB automatically)
├── main.cpp         # entry point
└── README.md
```