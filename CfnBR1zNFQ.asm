section .text
    global _start

_start:
    ; 使用寄存器进行加法运算示例
    mov eax, 10      ; 将10放入eax寄存器
    mov ebx, 20      ; 将20放入ebx寄存器
    add eax, ebx     ; eax = eax + ebx (结果是30)
    
    ; 将结果保存到内存位置（模拟保存结果）
    mov [result], eax
    
    ; 程序退出
    mov eax, 1       ; sys_exit系统调用号
    int 0x80         ; 调用内核

section .data
    result dd 0      ; 定义一个双字(4字节)来存储结果