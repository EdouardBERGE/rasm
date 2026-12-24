<img src="assets/logo.png" alt="Logo courtesy of Barjack" title="logo">

## Rasm Z80 assembler (is a COMMAND LINE tool)
    
Rasm was designed to be damn FAST and handle HUGE projects. On a modern machine, it can assemble millions of instructions in a blink of an eye (peak performance around 100 millions instructions per second). It's way faster than the best alternatives. Rasm also runs on almost any platform : Linux x64/ARM, MacOS Intel or ARM, Windows 32 bits or 64 bits, MS-DOS and even MorphOS

## Documentation

There is a cool French and English documentation, you should read it ;)

- EN: http://rasm.wikidot.com/english-index:home
- FR: http://rasm.wikidot.com/

## Integrated crunched sections

- Rasm know how to load&crunch on the fly files when doing INCBIN (including binaries)
- Rasm is able to assemble and crunch portions of code, and relocate following instructions
- Rasm can assemble as much code as you want in each memory space and break the 64K barrier before crunch!
- Many crunchers are supported: LZ4, LZ48, LZ49, ZX0, ZX7, Exomizer 2, AP-Ultra, LZSA1, LZSA2

## Native format

- CPC regular and extended cartridges*
- CPC snapshots up to 4M with RAM and ROM support
- CPC EDSK (as many as you want in update or generation mode)
- floppy HFE engine to manage ANY particular format
- CPC/ZX TAPE output
- CPC/ZX Binaries with or without AMSDOS/HOBETA header
- easy ZX snapshots for 48K and 128K model. Use the legendary linear BANKSET for easy output.
- you can initialize memory with a snapshot or a cartridge (usefull to patch memory)

## Extended Cartridge XPR and CPR as true existing hardware usage

Rasm is able to output extended CPR which is supported by ACE-DL and Pico-GX hardware cartdrige replacement. The extended CPR allows you to simply use up to 1.5M which fits the legacy CPR format. No silly unlock to switch 512K slots, if you define more than 512K, you can use it. The usage is simple. The 3 last bytes of the ROM 0 switch the 512K slot when they are read. #3FFF read select first slot, #3FFE select 2nd slot and #3FFD select last slot. If you wan to be compatible with true hardware, you have to consider as adress the switch function, so the 4 last bytes may be used by hardware.

Rasm is also able to output extended cartridge XPR up to 4M. The XPR format is more flexible. Rasm support only 512K slots but feel free to change the NBBK definition to benefit any mapping (like slots of 8 ROM only). The XPR represent an existing hardware (and not only Pico-GX). **That means if you use the XPR format, you know that you can produce physical copies. The hardware exists and is already set up.** There is no native way in Rasm to change NBBK definition. If you want so, tell me ;) As for extended CPR cartridge, the XPR format does not need an useless unlock to feature slot banking. The hardware XPR may break the 4M limit easily, the only limitation of 4M is due to Rasm (until...). The slot switching is the same : using ROM 0 mapping and selecting slot of NBBK ROM by reading bytes from #3FFF to #4000-numberOfSlots. It's simple and efficient.

[ACE-DL](https://roudoudou.com/ACE-DL/) emulator supports extended CPR and full XPR.
CPCEmuPower supports Rasm XPR
There is probably SugarBox emulator for XPR and other projects.

## Debug output

- relevant error messages
- web socket support
- symbols import, or export in files, CPC snapshot
- breakpoint export in CPC snapshot or files
- dependencies export for makefile creation
- rasm/REMU debug chunk in snapshot and cartridge for unprecedented debug experience*

  *the chunk is supported by many emulators like [ACE-DL](https://roudoudou.com/ACE-DL/), [SugarBox](https://github.com/Tom1975/SugarboxV2), [BEMU](https://github.com/rgiot/bemu/releases/tag/latest), ...

## Mostly unlimited design

- ORG checking, unlimited memory workspaces where labels are shared, bank management, structures
- conditionnal macro, unlimited & embeded loops with local labels, switch/case
- floating point engine, mathematical functions, ...
- crunched segments declaration may overflow the 64K limit as much as you want
- UTF8 characters mapper for any text remapping design

## Compatibility for archeology (with old versions of these assemblers)

- MAXAM (mostly calculations in 16 bits and integer processing)

up to Rasm v3.3.6, you can also emulate these assemblers
- AS80
- UZ80
- Pasmo
  
## Oldschool is beautiful

- Amsdos real & Microsoft basic 40bits float support

## Newschool is beautiful

- native FLOAT24 declaration support (which can be use with float24 library in RASM sources asset directory)
- integration in any software with all embedded possibilities
- AI/LLM easy usage with optimised markdown documentation of RASM in https://github.com/EdouardBERGE/rasm/tree/master/resources/md
- AI/LLM users may also use my Z80 profiler available in https://github.com/EdouardBERGE/z80profiler

## Quality

Each build is tested every release, with now close to 3000 automated tests. We use TDD, end-to-end and exploratory testing.

## History

The project was born a few years ago (2017) because i needed a really fast assembler in order to finish my demo before the deadline of the Alchemy 2017. The project was quite huge with approx 350.000 words to assemble but thanks to rasm, the 512K cartridge compiled in a blink of an eye even on my slow Atom CPU. Now Rasm is the reference for huge projects and ultra-fast assembling. You can expect tens of millions instructions per second on a modern CPU.

## Building RASM

As RASM does not rely on library or something, the compilation was always intended to be easy. I made simple makefile or scripts for this

### Linux / Raspberry PI

> make release

On Linux you can expect significant performance improvements with the mimalloc library

> make

and again to rebuild only rasm.c

> make superfastmi

### MacOS

> make -f makefile.MacOS release

### Windows with any recent Visual Studio release

> compilProd.bat

### Windows XP with latest supported MSVC 15

> win32Prod.bat

## Links

You can play with RASM live on https://cpc-playground.iiivan.org/

Arkos Tracker is powered by RASM on https://www.julien-nevo.com/arkostracker/

R-GX https://r-gx.com (Amstrad Plus generic engine) powered by RASM/ACE-DL using WEB-API https://www.youtube.com/@RaymanGX

RetroDev intégrated dev environnement with RASM by the Lord of the Bits! https://github.com/tlotb/retrodev

NEW! RASM on your CPC with developper studio! https://norecess464.weebly.com/news/pistudio-a-raspberry-pi-powered-ide-for-the-amstrad-cpc

![RASM on a CPC](https://github.com/EdouardBERGE/rasm/blob/master/Norecess.png)

RASM embedded in CPCSyntaxError emulator https://github.com/WacKEDmaN/CPCSyntaxError

![RASM embedded in CPCSyntaxError emulator](https://github.com/EdouardBERGE/rasm/blob/master/assets/cpcSyntax.png)

BTW there is many other assemblers you could try:

- ORGAMS http://orgams.wikidot.com/ (definitely the best native Z80 assembler on any machine)
- BASM https://github.com/cpcsdk/rust.cpclib/releases (powerfull and Orgams compatible assembler)
- VASM http://sun.hasenbraten.de/vasm/
- SjASM http://xl2s.tk/
- SjASMPlus (fork) https://github.com/z00m128/sjasmplus
- SjASMPlus (fork) https://github.com/sjasmplus/sjasmplus
- UZ80 http://cngsoft.no-ip.org/uz80.htm
- PASMO https://pasmo.speccy.org/

