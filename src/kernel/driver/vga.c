#include <stdint.h>
#include <stddef.h>
#include "driver/vga.h"

#define VGA_WIDTH  80
#define VGA_HEIGHT 25
#define VGA_MEMORY ((volatile uint16_t *)0xB8000)

static uint16_t vga_entry(char c, uint8_t color) {
    return (uint16_t)(uint8_t)c | ((uint16_t)color << 8);
}

int vgaLine(const char *msg, int line) {
    uint8_t color = 0x0F;

    if (!msg || line < 0 || line >= VGA_HEIGHT) {
        return -1;
    }

    size_t row_offset = (size_t)line * VGA_WIDTH;
    size_t col = 0;

    while (msg[col] != '\0' && col < VGA_WIDTH) {
        VGA_MEMORY[row_offset + col] = vga_entry(msg[col], color);
        col++;
    }

    while (col < VGA_WIDTH) {
        VGA_MEMORY[row_offset + col] = vga_entry(' ', color);
        col++;
    }

    return 0;
}