section .data
    hello db 'Hello', 10    ; 10 is the ASCII code for newline
    hello_len equ $ - hello ; length of the string

section .text
    global _start

_start:
    ; write system call
    mov eax, 4          ; sys_write
    mov ebx, 1          ; stdout file descriptor
    mov ecx, hello      ; message to write
    mov edx, hello_len  ; number of bytes to write
    int 0x80            ; call kernel

    ; exit system call
    mov eax, 1          ; sys_exit
    mov ebx, 0          ; exit status 0
    int 0x80            ; call kernel