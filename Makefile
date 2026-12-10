.PHONY: build run clear

CC          := gcc
AS          := nasm
LD          := ld
GRUB_MKRES  := grub-mkrescue
QEMU        := qemu-system-i386

BUILD_DIR   := build
ISO_DIR     := iso
KERNEL_BIN  := $(BUILD_DIR)/kernel.bin
ISO_IMG     := $(BUILD_DIR)/os.iso

CFLAGS      := -m32 -ffreestanding -O2 -Wall -Wextra -fno-pic -fno-stack-protector -Isrc/kernel -MMD -MP
ASFLAGS     := -f elf32
LDFLAGS     := -m elf_i386 -T linker.ld -nostdlib -z noexecstack

BOOT_OBJ    := $(BUILD_DIR)/boot.o
C_SRCS      := $(shell find src -name '*.c')
C_OBJS      := $(patsubst src/%.c,$(BUILD_DIR)/%.o,$(C_SRCS))
DEPS        := $(C_OBJS:.o=.d)
ALL_OBJS    := $(BOOT_OBJ) $(C_OBJS)

build: $(ISO_IMG)

$(BOOT_OBJ): src/boot/boot.asm
	@mkdir -p $(dir $@)
	$(AS) $(ASFLAGS) $< -o $@

$(BUILD_DIR)/%.o: src/%.c
	@mkdir -p $(dir $@)
	$(CC) $(CFLAGS) -c $< -o $@

$(KERNEL_BIN): $(ALL_OBJS) linker.ld
	$(LD) $(LDFLAGS) -o $@ $(ALL_OBJS)

$(ISO_IMG): $(KERNEL_BIN) $(ISO_DIR)/boot/grub/grub.cfg
	@mkdir -p $(ISO_DIR)/boot/grub
	cp $(KERNEL_BIN) $(ISO_DIR)/boot/kernel.bin
	$(GRUB_MKRES) -o $(ISO_IMG) $(ISO_DIR)

run: $(ISO_IMG)
	$(QEMU) -cdrom $(ISO_IMG)

clear:
	rm -rf $(BUILD_DIR) $(ISO_DIR)/boot/kernel.bin

-include $(DEPS)