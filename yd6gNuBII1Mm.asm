section .data
    ; 数据段（用于定义常量或初始化数据）
    result_msg db 'Sum result: ', 0
    newline db 10, 0  ; 换行符

section .bss
    ; 未初始化数据段
    result_str resb 12  ; 用于存储数字转换后的字符串

section .text
    global _start

_start:
    ; 使用寄存器进行计算
    mov eax, 10      ; 将值10放入寄存器eax
    mov ebx, 20      ; 将值20放入寄存器ebx
    mov ecx, 30      ; 将值30放入寄存器ecx
    mov edx, 40      ; 将值40放入寄存器edx

    ; 计算和
    add eax, ebx     ; eax = eax + ebx (10 + 20 = 30)
    add eax, ecx     ; eax = eax + ecx (30 + 30 = 60)
    add eax, edx     ; eax = eax + edx (60 + 40 = 100)

    ; 结果现在存储在eax中
    ; 将eax中的结果（100）保存到内存中
    mov [result_str], eax

    ; 退出程序
    mov ebx, 0       ; 退出状态
    mov eax, 1       ; 系统调用号 (sys_exit)
    int 0x80         ; 调用内核