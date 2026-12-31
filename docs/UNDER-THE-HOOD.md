# Under the hood

| | |
|---|---|
| Bytes explained | 16,384, 100% |
| BASIC program | 284 lines, 5,799 bytes |
| Machine code | 3,645 bytes |
| Everything else, BASIC included | 12,739 bytes |
| Instructions | 1,782 |
| Commented | 829, 46.5% |
| Routines and labels | 158 |
| sha1 of the dump | `a66e19e58ac5b4da7db071ca7ead40c28a332198` |

The listing reassembles into **the same cartridge, byte for byte**. The program as text is in `src/marinebattle.bas`.

Of the machine code comments, 138 were written by hand. The rest are added by a program of ours: which variable, submarine field or sound register is touched. All 284 lines of BASIC are explained; sometimes one note covers a run of them. The comments are in Spanish.

## Who does what

BASIC handles the title screen, the signs, the levels and the sinking. Each pass of the game is done in machine code (`vuelta`, 0x9A32). Between passes, BASIC hands it a new **random number** and checks whether you have been sunk.

## The screen is the workbench

The submarines, the plane and the ships are characters. Only the shots, the charges, the bombs and the parachutist are sprites.

Before painting anything the program looks at what is in that square: it only writes over it **if it is water or sky**. So one submarine passes behind another without erasing it.

## The sea moves

The waves are eight drawings that take turns in the surface characters. The drawing is changed once and the whole sea moves.

## A piece that is skipped

At 0xA45D there are five bytes from an earlier version: a repeated instruction and a jump. The program goes over them and never runs them. Another routine, `nada`, 0xA151, just returns: something used to be there.

## The one inside 3D Tennis

A piece of this cartridge, over two thousand bytes, was left in the memory of [3D Tennis](https://antxiko.github.io/3DTennis-disassembly/), also by ASCII.

## What we checked

- A whole game, as far as the third level, with the keys on our emulator.
- We haven't tried the joysticks.
- It has not been tried on a real MSX.
