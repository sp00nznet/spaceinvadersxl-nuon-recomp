# Contributing

Issues and pull requests are welcome.

## The one rule

**Nothing from the disc goes in the repository.** No disc images, no
`nuon.run` or `.cof` files, no recompiled C, no disassembly listings.
The toolkit ships; its output is made on each person's machine from their own
disc. `.gitignore` covers the usual paths; check `git status` before you
commit anyway. Screenshots of the game running are fine.

## Where a fix belongs

- A missing instruction, a BIOS call, a walker or emitter bug: almost
  everything belongs in [nuonrecomp](https://github.com/sp00nznet/nuonrecomp),
  because every NUON title shares it. Fix it there, then move this repo's
  submodule.
- Only what is specific to this game belongs here: its build options in
  `CMakeLists.txt`, its setup, its notes in `docs/`.

## Before a pull request

Build from a clean tree (`Setup.cmd`, or the README's step-by-step route)
and play past the screen you changed. Say what you checked and how far it
got. A scripted run is easy to share:
`MPE_PAD=600:2000,630:0 MPE_RECORD=rec build\Release\<game>.exe <disc>`
records every frame (see the toolkit's `docs/RUNTIME.md`).
