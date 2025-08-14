/* kernel.c - 内核主文件 */

// 定义硬件的内存映射I/O地址
#define UART_BASE ((volatile unsigned char *)0x09000000)
#define VGA_BASE ((volatile unsigned int *)0x40000000)

// 串口输出函数
void serial_puts(const char *s)
{
    while (*s) {
        *UART_BASE = *s;
        s++;
    }
}

// VGA输出函数：在屏幕(0,0)位置画一个100x100的红色方块
// QEMU virt机器默认的屏幕分辨率是1024x768
void vga_draw_box()
{
    // 屏幕宽度
    const int width = 1024;
    // 颜色：0x00FF0000 是红色 (AARRGGBB格式，这里alpha被忽略)
    const unsigned int color = 0x00FF0000;

    for (int y = 0; y < 100; y++) {
        for (int x = 0; x < 100; x++) {
            // 计算像素在显存中的位置
            // 地址 = 基地址 + (行号 * 屏幕宽度 + 列号)
            VGA_BASE[y * width + x] = color;
        }
    }
}

// C代码入口函数
void main()
{
    // 调用串口输出函数
    serial_puts("serial out\n");

    // 调用VGA输出函数
    vga_draw_box();

    // 内核任务完成，进入无限循环
    while (1) {
        // 使用wfe指令使处理器进入低功耗等待状态，直到有事件发生
        // 这比空的while(1);循环更有效率
        asm volatile ("wfe");
    }
}
