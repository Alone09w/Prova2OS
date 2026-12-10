ENTRY(_start)

SECTIONS
{
    /* Carica il kernel a 1 MiB (indirizzo standard per kernel Multiboot) */
    . = 1M;

    /* L'header Multiboot deve stare vicino all'inizio del file */
    .text ALIGN(4K) :
    {
        *(.multiboot)
        *(.text)
    }

    /* Dati costanti di sola lettura */
    .rodata ALIGN(4K) :
    {
        *(.rodata)
    }

    /* Dati inizializzati */
    .data ALIGN(4K) :
    {
        *(.data)
    }

    /* Dati non inizializzati e stack */
    .bss ALIGN(4K) :
    {
        *(COMMON)
        *(.bss)
    }
}