section .text
    global add_numbers

; Function to add two numbers
; Receives two integers in EAX and EBX registers
; Returns sum in EAX register
add_numbers:
    add eax, ebx      ; Add EBX to EAX
    ret               ; Return with result in EAX