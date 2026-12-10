#include <stdint.h>
#include <stddef.h>

#include "driver/vga.h"

void kernel_main() 
{
    vgaLine("CONST", 0);
}