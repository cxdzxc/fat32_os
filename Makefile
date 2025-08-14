# Makefile for a simple AArch64 kernel for Windows

# --- Toolchain and QEMU Paths ---
# 使用您提供的Windows绝对路径。
# 为了让make工具更好地兼容，这里使用了正斜杠'/'。
TOOLCHAIN_DIR = D:/Program Files (x86)/Arm GNU Toolchain aarch64-none-elf/14.3 rel1/bin
QEMU_PATH = "D:/qemu2025_0210/qemu-system-aarch64.exe"

# --- Tool Definitions ---
# 为每个工具的完整路径加上引号，以正确处理路径中的空格。
CC = "$(TOOLCHAIN_DIR)/aarch64-none-elf-gcc"
AS = "$(TOOLCHAIN_DIR)/aarch64-none-elf-as"
LD = "$(TOOLCHAIN_DIR)/aarch64-none-elf-ld"

# --- Compiler and Linker Flags ---
CFLAGS = -Wall -O2 -ffreestanding -g -mcpu=cortex-a53
LDFLAGS = -nostdlib -T linker.ld

# --- Source and Object Files ---
OBJS = start.o kernel.o
TARGET = kernel.elf

# --- Build Rules ---

# 默认目标 "all"
all: $(TARGET)

# 链接规则
$(TARGET): $(OBJS)
	$(LD) $(LDFLAGS) -o $(TARGET) $(OBJS)

# C文件编译规则
kernel.o: kernel.c
	$(CC) $(CFLAGS) -c $< -o $@

# 汇编文件编译规则
start.o: start.S
	$(AS) $< -o $@

# 运行规则
run: all
	$(QEMU_PATH) -M virt -cpu cortex-a53 -kernel $(TARGET) -serial stdio

# 适用于Windows CMD的清理规则
clean:
	cmd /c "if exist *.o del *.o & if exist *.elf del *.elf"

# 伪目标
.PHONY: all run clean
