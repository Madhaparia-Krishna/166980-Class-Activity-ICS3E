section .text
    global factorial

factorial:
    mov eax, 1         ; result = 1
    cmp edi, 1
    jbe .done           ; if n <= 1 return 1

.loop:
    imul eax, edi       ; result *= n
    dec edi             ; n--
    cmp edi, 1
    jge .loop

.done:
    ret
