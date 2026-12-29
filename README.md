# Sirwood - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **Sirwood** (Opera Soft, 1990) for the MSX, a two-sided tape.

- **100 %** of the binary explained: 41,070 bytes of code and 134,038 of named data; not one byte unassigned.
- **91.8 %** of the instructions commented, 2,451 routines and labels.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- Two endings, and what decides which one you get: [SECRETS AND BUGS](docs/SECRETS-AND-BUGS.md).
- All three levels in full, with who carries each item and each weapon: [THE MAPS](docs/THE-MAPS.md).
- The opening tale, scene by scene: [THE TALE](docs/THE-TALE.md).
- Every picture and sound comes from reading the tape or running it on our own emulator.

The site: <https://antxiko.github.io/Sirwood-disassembly/>
(in Spanish: <https://antxiko.github.io/Sirwood-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `sirwood_a.tsx y sirwood_b.tsx` (sha1 `178c3409...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
