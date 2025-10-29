; x86汇编程序 - 使用寄存器计算和
; 计算 10 + 20 + 30 + 40 的和

section .data
    result_msg db 'The sum is: ', 0
    newline db 10, 0  ; 换行符

section .bss
    result resb 4     ; 存储结果的缓冲区

section .text
    global _start

_start:
    ; 使用寄存器进行计算
    mov eax, 10       ; 将第一个数加载到eax寄存器
    mov ebx, 20       ; 将第二个数加载到ebx寄存器
    add eax, ebx      ; eax = eax + ebx (10 + 20 = 30)
    
    mov ebx, 30       ; 将第三个数加载到ebx寄存器
    add eax, ebx      ; eax = eax + ebx (30 + 30 = 60)
    
    mov ebx, 40       ; 将第四个数加载到ebx寄存器
    add eax, ebx      ; eax = eax + ebx (60 + 40 = 100)
    
    ; 此时eax寄存器包含和 (100)
    
    ; 将结果保存到内存
    mov [result], eax
    
    ; 程序退出
    mov eax, 1        ; sys_exit系统调用号
    mov ebx, 0        ; 退出状态
    int 0x80          ; 调用内核