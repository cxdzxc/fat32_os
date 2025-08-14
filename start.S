// start.S
// 内核的汇编入口点

// .section 指令告诉汇编器将接下来的代码放入 .text section
.section .text.boot

// .global 指令将 _start 符号导出，使其对链接器可见。
// 链接器会默认寻找 _start 作为程序的入口点。
.global _start

_start:
    // 在AArch64架构中，没有专门的堆栈指针寄存器，
    // 而是使用通用寄存器 sp。
    // 在进入C代码之前，我们需要设置一个有效的堆栈。
    // 我们将堆栈指针设置为一个安全的高位内存地址。
    // 此处设置为 0x40080000（RAM起始地址 + 512KB），为堆栈留出空间。
    // ldr 是加载指令，x0 是一个临时寄存器。
    ldr x0, =0x40080000
    // mov sp, x0 将 x0 的值赋给堆栈指针寄存器 sp。
    mov sp, x0

    // b 指令是一个无条件跳转指令。
    // 跳转到 C 代码中的 main 函数。
    // 链接器将解析 main 的地址。
    b main

    // 理论上代码不会执行到这里，但放置一个无限循环以防万一。
halt:
    wfe // Wait for event，一种低功耗等待状态
    b halt
