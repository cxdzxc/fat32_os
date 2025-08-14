/* linker.ld - 链接器脚本 (修复RWX警告) */

ENTRY(_start)

/*
 * 定义程序头 (Program Headers)，也就是内存中的段 (Segments)。
 * 我们定义两个段：一个用于存放代码(text)，一个用于存放数据(data)。
 */
PHDRS
{
    text_segment PT_LOAD FLAGS(5);  /* 代码段: 权限 R+X = 4+1=5 (可读+可执行) */
    data_segment PT_LOAD FLAGS(6);  /* 数据段: 权限 R+W = 4+2=6 (可读+可写) */
}

SECTIONS
{
    . = 0x40080000;

    /*
     * .text section: 存放代码和只读数据。
     * 最后的 ':text_segment' 将这个section分配给我们上面定义的text_segment。
     */
    .text :
    {
        KEEP(*(.text.boot))
        *(.text*)
        *(.rodata*)
    } :text_segment

    /*
     * 为了安全和性能，通常将数据段按页(4K)对齐。
     */
    . = ALIGN(4096);

    /*
     * .data section: 存放已初始化的数据。
     * 分配到我们上面定义的data_segment。
     */
    .data :
    {
        *(.data*)
    } :data_segment

    /*
     * .bss section: 存放未初始化的数据。
     * 也分配到data_segment。
     */
    .bss (NOLOAD) :
    {
        __bss_start = .;
        *(.bss*)
        *(COMMON)
        __bss_end = .;
    } :data_segment

    __bss_size = __bss_end - __bss_start;

    /DISCARD/ :
    {
        *(.comment)
        *(.note*)
    }
}
