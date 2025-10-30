; x86汇编程序：使用寄存器计算和
section .data
    result db 'Sum: ', 0
    newline db 10, 0

section .bss
    output resb 20

section .text
    global _start

_start:
    ; 将几个数值加载到寄存器中
    mov eax, 10      ; 第一个数
    mov ebx, 20      ; 第二个数
    mov ecx, 30      ; 第三个数
    mov edx, 40      ; 第四个数

    ; 计算和
    add eax, ebx     ; eax = eax + ebx (10 + 20 = 30)
    add eax, ecx     ; eax = eax + ecx (30 + 30 = 60)
    add eax, edx     ; eax = eax + edx (60 + 40 = 100)

    ; 将结果转换为字符串并输出
    mov ebx, eax     ; 将结果保存到ebx
    mov eax, 4       ; sys_write系统调用号
    mov ecx, result  ; 输出字符串地址
    mov edx, 5       ; 字符串长度
    int 0x80         ; 调用系统

    ; 将数字转换为字符串并输出
    mov eax, ebx     ; 恢复结果值
    call print_number

    ; 输出换行符
    mov eax, 4       ; sys_write系统调用号
    mov ecx, newline ; 换行符地址
    mov edx, 1       ; 长度
    int 0x80         ; 调用系统

    ; 程序退出
    mov eax, 1       ; sys_exit系统调用号
    xor ebx, ebx     ; 退出状态
    int 0x80         ; 调用系统

; 将数字转换为字符串并打印的子程序
print_number:
    push eax
    push ebx
    push ecx
    push edx

    mov ecx, 10      ; 除数
    mov ebx, output + 19  ; 输出缓冲区末尾
    mov byte [ebx], 0     ; 空终止符
    dec ebx
    mov byte [ebx], 10    ; 换行符

    convert_loop:
        xor edx, edx      ; 清除余数
        div ecx           ; eax / 10
        add dl, '0'       ; 余数转换为ASCII
        dec ebx
        mov [ebx], dl     ; 存储数字字符
        test eax, eax     ; 检查商是否为0
        jnz convert_loop  ; 如果不为0，继续循环

    ; 输出数字字符串
    mov eax, 4       ; sys_write系统调用号
    mov ecx, ebx     ; 输出字符串地址
    mov edx, output + 20 - ebx ; 字符串长度
    int 0x80         ; 调用系统

    pop edx
    pop ecx
    pop ebx
    pop eax
    ret