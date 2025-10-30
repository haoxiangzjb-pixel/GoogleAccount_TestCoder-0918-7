; x86汇编程序：使用寄存器计算和
section .data
    result_msg db 'The sum is: ', 0
    newline db 10, 0

section .bss
    result resb 4

section .text
    global _start

_start:
    ; 将数值加载到寄存器中
    mov eax, 10      ; 第一个数存入eax
    mov ebx, 20      ; 第二个数存入ebx
    mov ecx, 30      ; 第三个数存入ecx
    mov edx, 40      ; 第四个数存入edx

    ; 执行加法运算
    add eax, ebx     ; eax = eax + ebx (10 + 20 = 30)
    add eax, ecx     ; eax = eax + ecx (30 + 30 = 60)
    add eax, edx     ; eax = eax + edx (60 + 40 = 100)

    ; 结果现在在eax寄存器中 (100)

    ; 退出程序
    mov ebx, 0       ; 退出状态
    mov eax, 1       ; sys_exit系统调用号
    int 0x80         ; 调用内核