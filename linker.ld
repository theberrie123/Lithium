/* linker.ld - linker script for /init ELF */
ENTRY(_start)      /* entry symbol for ELF loader */

OUTPUT_FORMAT(elf32-i386)
OUTPUT_ARCH(i386)

SECTIONS
{
    /* Start loading at 0x400000 (safe identity-mapped RAM) */
    . = 0x400000;

    /* Text section */
    .text : {
        _start = .;           /* set entry point symbol */
        *(.text*)
    }

    /* Read-only data */
    .rodata : {
        *(.rodata*)
    }

    /* Initialized data */
    .data : {
        *(.data*)
    }

    /* Uninitialized data (BSS) */
    .bss : {
        __bss_start = .;
        *(.bss*)
        __bss_end = .;
    }
}

