# spaceinvadersxl-nuon-recomp

**A static recompilation of *Space Invaders XL* (Taito / VM Labs, NUON, 2001),
built on [nuonrecomp](https://github.com/sp00nznet/nuonrecomp).**

Space Invaders XL is the NUON's take on the 1978 arcade game: the original,
plus a 3D remake with a battle mode and time attack. This port recompiles the
game's own MPE machine code to C and runs it natively on Windows, from your
disc image. The toolkit is a submodule; this repo holds only what is specific
to the game, which is almost nothing: it builds with no game-specific options.

Sister ports: [ballistic-nuon-recomp](https://github.com/sp00nznet/ballistic-nuon-recomp).

> **No game data, no generated code.** Use your own disc image. It stays in
> the gitignored `game/` folder, and everything derived from it in `work/`.

![Space Invaders XL recompiled: a game in progress](docs/img/hero.gif)

## Status

**v0.1.0, pre-alpha. Playable.** The title screen, the main menu and a game
of Space Invaders run: shooting, scoring, the UFO, eroding shields.

| | |
|---|---|
| Functions recompiled | 1,213 in 195 units (the program plus 194 overlays) |
| Game-specific options | none |
| Longest scripted run | 4,000 fields, no fault |

Not yet: audio; a letter or two of the menu font drops out per frame; Battle
Mode and Time Attack have not been played through. See [ROADMAP.md](ROADMAP.md).

## Screenshots

| | | |
|---|---|---|
| ![Title](docs/img/title.png) | ![Main menu](docs/img/menu.png) | ![In game](docs/img/game.png) |

## Getting Started

You need **your own disc image** of *Space Invaders XL (USA)* as an `.iso`.
Nothing from the game is in this repository or downloaded for you.

### Quick start (Windows)

1. Download this repo (the green **Code** button, then **Download ZIP**, or
   clone it with submodules).
2. Put your disc image in `game\` (or leave it in Downloads).
3. Double-click **`Setup.cmd`**. It checks for CMake and offers to install it,
   builds the toolkit, finds your disc image, extracts the game's program to
   `work\`, recompiles it and starts the game. The first build takes a few
   minutes. Problems are explained in one line; details go to `setup.log`.

### Step by step

Prerequisites: Git, CMake 3.16+, Visual Studio 2022 Build Tools (C++).

1. ```
   git clone --recursive https://github.com/sp00nznet/spaceinvadersxl-nuon-recomp
   cd spaceinvadersxl-nuon-recomp
   ```
   Forgot `--recursive`? Run `git submodule update --init --recursive`.
2. ```
   cmake -S . -B build
   cmake --build build --config Release --target mperecomp
   mkdir work
   build\nuonrecomp\Release\mperecomp.exe extract "game\Space Invaders XL (USA).iso" work\spaceinvadersxl.cof
   ```
   Expected: `wrote work\spaceinvadersxl.cof (4489397 bytes, entry 0x80010000)`.
3. Configure again so CMake sees the program, and build the game:
   ```
   cmake -S . -B build
   cmake --build build --config Release
   build\Release\spaceinvadersxl.exe "game\Space Invaders XL (USA).iso"
   ```

## Controls

| Key | Button |
|---|---|
| Enter or Space | Start |
| X | A (fire, confirm) |
| Z | B |
| arrows | d-pad |
| Q / E | L / R |

The window has to have focus. `MPE_HEADLESS=1`, `MPE_RECORD=dir` (every frame
as a BMP) and `MPE_PAD` (scripted buttons) are described in
[the toolkit's RUNTIME.md](https://github.com/sp00nznet/nuonrecomp/blob/main/docs/RUNTIME.md).
For example, this starts a game by itself:

```
set MPE_PAD=700:2000,720:0,900:4000,920:0,1050:4000,1070:0
build\Release\spaceinvadersxl.exe "game\Space Invaders XL (USA).iso"
```

## Documentation

- [docs/DISC.md](docs/DISC.md): the disc, the program's sections, what bring-up needed
- [ROADMAP.md](ROADMAP.md), [CHANGELOG.md](CHANGELOG.md), [CONTRIBUTING.md](CONTRIBUTING.md)
- The toolkit's [README](https://github.com/sp00nznet/nuonrecomp) and `docs/`: the formats, the instruction encoding, the runtime

## Contributors

See **[CONTRIBUTORS.md](CONTRIBUTORS.md)**.

## License

MIT for this repository's own files ([LICENSE](LICENSE)). Space Invaders XL is
© 2001 Taito Corporation; nothing from the disc, and nothing generated from
it, is in this repository ([NOTICE.md](NOTICE.md)).
