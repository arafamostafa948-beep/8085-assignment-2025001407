; Name: Mostafa Adel Abdelgayd
; Student ID: 2025001407
; Section: Section 2
; Question: Q3 - Count Even and Odd Numbers
;
; Input : 2500H = N (array length, N >= 1), array starts at 2501H
; Output: 2600H = count of even numbers, 2601H = count of odd numbers
;
; Registers: C = loop counter, D = even count, E = odd count, HL = array pointer

        LDA 2500H       ; A = N
        MOV C,A         ; C = loop counter
        LXI H,2501H     ; HL points to first array element
        MVI D,00H       ; even counter = 0
        MVI E,00H       ; odd counter = 0

LOOP:   MOV A,M         ; A = current element
        ANI 01H         ; keep only bit 0 (LSB): 0 = even, 1 = odd
        JZ IS_EVEN      ; result zero -> number is even
        INR E           ; otherwise odd, odd count++
        JMP NEXT
IS_EVEN: INR D          ; even count++
NEXT:   INX H           ; move to next element
        DCR C           ; N = N - 1
        JNZ LOOP        ; repeat until all elements are checked

        MOV A,D
        STA 2600H       ; store even count
        MOV A,E
        STA 2601H       ; store odd count
        HLT
