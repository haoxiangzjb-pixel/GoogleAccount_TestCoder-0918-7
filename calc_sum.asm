; x86汇编程序 - 使用寄存器计算和
section .data
    ; 数据段（可选）
    msg db 'Sum result: ', 0
    result_str db '        ', 10, 0  ; 用于存储结果字符串

section .text
    global _start

_start:
    ; 将要相加的值加载到寄存器中
    mov eax, 10      ; 将10加载到EAX寄存器
    mov ebx, 20      ; 将20加载到EBX寄存器
    mov ecx, 30      ; 将30加载到ECX寄存器
    mov edx, 40      ; 将40加载到EDX寄存器
    
    ; 执行加法运算
    add eax, ebx     ; EAX = EAX + EBX = 10 + 20 = 30
    add eax, ecx     ; EAX = EAX + ECX = 30 + 30 = 60
    add eax, edx     ; EAX = EAX + EDX = 60 + 40 = 100
    
    ; 此时EAX寄存器包含计算结果(100)
    ; 我们可以使用EAX中的值做进一步处理
    mov esi, eax     ; 将结果保存到ESI寄存器作为备份
    
    ; 程序退出
    mov eax, 1       ; 系统调用号 (sys_exit)
    mov ebx, 0       ; 退出状态
    int 0x80         ; 调用内核