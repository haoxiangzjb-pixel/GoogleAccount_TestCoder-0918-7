section .data
    hello_msg db 'Hello', 0xA    ; Define the string 'Hello' followed by a newline
    msg_len equ $ - hello_msg    ; Calculate the length of the string

section .text
    global _start                ; Entry point for the linker

_start:
    ; System call to write (sys_write)
    mov eax, 4          ; System call number for write (4 on x86 Linux)
    mov ebx, 1          ; File descriptor (1 = stdout)
    mov ecx, hello_msg  ; Pointer to the message to write
    mov edx, msg_len    ; Number of bytes to write
    int 0x80            ; Call kernel

    ; System call to exit (sys_exit)
    mov eax, 1          ; System call number for exit (1 on x86 Linux)
    mov ebx, 0          ; Exit status (0 = success)
    int 0x80            ; Call kernel