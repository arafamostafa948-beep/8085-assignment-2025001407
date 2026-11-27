; Name: Mostafa Adel Abdelgayd
; Student ID: 2025001407
; Section: Section 2
; Question: Q1 - 8-Bit Addition with Carry
;
; Input : 2500H = first number, 2501H = second number
; Output: 2502H = 8-bit sum, 2503H = carry (00H or 01H)

        LDA 2500H       ; A = first number
        MOV B,A         ; B = first number
        LDA 2501H       ; A = second number
        ADD B           ; A = A + B, CY flag set if carry occurs
        STA 2502H       ; store the 8-bit sum
        MVI A,00H       ; A = 0 (MVI does not affect flags)
        ACI 00H         ; A = 0 + 0 + CY  -> A = carry (00H or 01H)
        STA 2503H       ; store the carry
        HLT
