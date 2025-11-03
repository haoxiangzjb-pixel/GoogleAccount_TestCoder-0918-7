section .text
    global _start

; Function to add two numbers
; Parameters: two integers in EAX and EDX
; Returns: sum in EAX
add_numbers:
    add eax, edx      ; Add EDX to EAX
    ret

; Main function for testing
_start:
    mov eax, 5        ; Load first number (5)
    mov edx, 3        ; Load second number (3)
    call add_numbers  ; Call the addition function
    ; Result is now in EAX (should be 8)
    
    ; Exit program
    mov ebx, 0        ; Exit status
    mov eax, 1        ; System call number for exit
    int 0x80          ; Call kernel