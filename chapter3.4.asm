Section .text
    global _start

_start:
    jmp piss


shit:
    pop ebx
    xor eax,eax
    mov byte [ebx + 7], al ; this shit makes the last bit null. ebx points to adddress of /bin/shA
    pop edi;this is so that the fucking stack does not override /shA, it is just optimized add 4 esp
    push eax
    push ebx
    xor edx, edx
    mov ecx, esp
    mov al, 11
    int 0x80

piss:
    Call shit
    Db '/bin/shA'

