#ifndef DRIVER_VGA_H
#define DRIVER_VGA_H

#define VGA_MEMORY ((volatile uint16_t *)0xB8000)
#define VGA_WIDTH  80
#define VGA_HEIGHT 25

int vgaLine(const char *msg, int line);

#endif