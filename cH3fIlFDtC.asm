section .text
    global _start

_start:
    ; 使用寄存器进行加法运算
    mov eax, 10      ; 将第一个数(10)加载到EAX寄存器
    mov ebx, 20      ; 将第二个数(20)加载到EBX寄存器
    add eax, ebx     ; 将EAX和EBX相加，结果存储在EAX中
    ; 此时EAX寄存器中包含30（即10+20的结果）

    ; 退出程序
    mov eax, 1       ; sys_exit系统调用号
    mov ebx, 0       ; 退出状态
    int 0x80         ; 调用内核