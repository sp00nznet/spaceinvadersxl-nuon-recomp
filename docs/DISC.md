# Space Invaders XL disc layout

Measured with `mperecomp info` on the USA disc.

| File | Size | What |
|---|---|---|
| `NUON/nuon.run` | 4,490,533 | the program: Bles wrapper (1,136 bytes) + MPE COFF |
| `NUON/spaceinv.dat` | 302,200,832 | game data, read through the BIOS media calls |
| `NUON/nuon.n16` | 202,752 | not yet examined |
| `NUON/SIXL.TXT` | 57 | text |

COFF: 214 sections. `text` (0x5fb88 bytes at 0x80010000, the entry) holds
the program that runs on MPE 3. 194 code sections are overlays: linked to run
in MPE local memory at 0x2030xxxx (vaddr) but stored in main RAM (paddr), the
SDK's `mpr*` renderer pieces (`mprtri`, `mprsprc`, `mprimg`, ...) and small
`innNNN` routines. The toolkit recompiles each as its own unit.

## Bring-up

Two toolkit changes were needed, both general (nuonrecomp#11):

- A comm handler reached only through a pointer sat after zero fill, which
  decodes as `add r0,r0`; the walker now treats zero fill as padding.
- Five instruction forms: `modulo rN`, a bare `dec`, `cmp rN,>>#n`, `mul_p`
  with a vector multiplier, and `or`/`eor` with a register rotate.
