; x86汇编程序：使用寄存器计算两个数的和（第二个版本）

section .data
    value1  dd  100         ; 第一个数
    value2  dd  200         ; 第二个数
    sum     dd  0           ; 存储和的结果

section .text
    global _start

_start:
    ; 将value1加载到ECX寄存器
    mov ecx, [value1]
    
    ; 将value2加载到EDX寄存器
    mov edx, [value2]
    
    ; 将ECX和EDX相加，结果存储在EAX中
    add ecx, edx
    mov eax, ecx
    
    ; 将结果保存到sum变量
    mov [sum], eax
    
    ; 程序退出
    mov eax, 1      ; sys_exit系统调用号
    xor ebx, ebx    ; 退出状态码
    int 0x80        ; 调用内核