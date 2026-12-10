MBALIGN   equ  1 << 0
MEMINFO   equ  1 << 1
FLAGS     equ  MBALIGN | MEMINFO
MAGIC     equ  0x1BADB002
CHECKSUM  equ -(MAGIC + FLAGS)

section .multiboot
align 4
    dd MAGIC
    dd FLAGS
    dd CHECKSUM

section .bss
align 16
stack_bottom:
    resb 16384        ; 16 KB di stack
stack_top:

section .text
global _start
extern kernel_main

_start:
    mov esp, stack_top
    cli               ; disabilita gli interrupt finché IDT/PIC non sono pronti

    call kernel_main

    cli               ; se kernel_main dovesse tornare, ferma la CPU
.hang:
    hlt
    jmp .hang