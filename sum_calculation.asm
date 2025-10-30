; x86 Assembly program to calculate sum of two numbers using registers
; This program adds two numbers stored in registers and saves the result

section .data
    num1 dd 15          ; First number (32-bit)
    num2 dd 25          ; Second number (32-bit)
    result dd 0         ; Storage for result

section .text
    global _start

_start:
    ; Load first number into EAX register
    mov eax, [num1]
    
    ; Load second number into EBX register
    mov ebx, [num2]
    
    ; Add EBX to EAX (EAX = EAX + EBX)
    add eax, ebx
    
    ; Store the result in the memory location pointed by result
    mov [result], eax

    ; Exit program
    mov eax, 1          ; sys_exit system call
    xor ebx, ebx        ; exit status 0
    int 0x80            ; call kernel