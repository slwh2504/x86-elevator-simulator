# Elevator Simulator (x86 Assembly)

A menu-driven elevator simulator written in 32-bit x86 assembly (NASM syntax) for Linux, using raw system calls (`int 0x80`) for all input and output.

## Features
- Request a floor (1 to 10) with input validation
- Queue of up to 5 pending requests
- 500 kg total weight limit
- Penthouse (floor 10) needs an access code
- Maintenance mode that blocks new requests
- Processing serves the nearest requested floor first and prints each floor as the elevator moves
- Trip report: total floors travelled and requests completed
- Own routines for reading a line, parsing digits and printing integers

## Build and run (Linux)
```
nasm -f elf32 elevator.asm -o elevator.o
ld -m elf_i386 elevator.o -o elevator
./elevator
```
On 64-bit Linux you may need `gcc-multilib` or equivalent 32-bit support.
