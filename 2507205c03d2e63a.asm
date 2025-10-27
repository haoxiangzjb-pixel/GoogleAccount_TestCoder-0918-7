; x86汇编程序 - 使用寄存器计算和
section .data
    ; 数据段 - 本程序中不需要特殊数据

section .bss
    ; 未初始化数据段
    result resd 1    ; 用于存储结果的内存位置

section .text
    global _start

_start:
    ; 初始化寄存器
    mov eax, 5       ; EAX = 5
    mov ebx, 10      ; EBX = 10
    mov ecx, 15      ; ECX = 15
    mov edx, 20      ; EDX = 20
    
    ; 计算寄存器的总和
    ; 将所有寄存器的值相加
    mov edi, eax     ; EDI = EAX (5)
    add edi, ebx     ; EDI = EDI + EBX (5 + 10 = 15)
    add edi, ecx     ; EDI = EDI + ECX (15 + 15 = 30)
    add edi, edx     ; EDI = EDI + EDX (30 + 20 = 50)
    
    ; 此时EDI寄存器包含所有值的和 (5 + 10 + 15 + 20 = 50)
    
    ; 将结果存储到内存
    mov [result], edi
    
    ; 程序正常退出
    mov eax, 1       ; 系统调用号1 (sys_exit)
    xor ebx, ebx     ; 退出状态为0 (使用异或清零)
    int 0x80         ; 调用Linux内核