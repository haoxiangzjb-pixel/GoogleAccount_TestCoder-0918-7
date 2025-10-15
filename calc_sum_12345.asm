section .text
    global _start

_start:
    ; 将值加载到寄存器中
    mov eax, 10      ; 将第一个数 10 放入 EAX 寄存器
    mov ebx, 20      ; 将第二个数 20 放入 EBX 寄存器
    
    ; 计算和
    add eax, ebx     ; EAX = EAX + EBX，结果保存在 EAX 中
    
    ; 将结果保存到内存（可选）
    mov [result], eax ; 将 EAX 中的和保存到 result 变量
    
    ; 退出程序
    mov eax, 1       ; sys_exit 系统调用号
    int 0x80         ; 调用内核

section .data
    result dd 0      ; 定义一个双字（32位）变量用于保存结果