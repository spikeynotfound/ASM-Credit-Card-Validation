; Validate_CC.asm
; Author(s):            Yuvraj Singh Rautela, Andrew Mugisa
; Student Number(s):    041251390, 041190496
; Date:                 08 Dec 2026
;
; Purpose:              Decide if a credit card number is valid. Adds the sum
;                       of the odd digits and the sum of the even digits and
;                       checks if the total is evenly divisible by 10
;                       (remainder 0). Remainder 0 = VALID, otherwise INVALID.
;                       Example: 8 + 12 = 20, 20 / 10 remainder 0 -> VALID
;
; Preconditions:        A = sum of the odd digits  (pass by value)
;                       B = sum of the even digits (pass by value)
;
; Notes:                No iteration - validates one card per call.
;                       A + B must fit in 8 bits (max 255).
;                       idiv: D / X -> quotient in X, remainder in D
;
; Postcondition:        A = 1 if the card is VALID, 0 if INVALID
;                       A, B, X and CCR are destroyed
;                       Y is NOT changed
;
; Subroutine has no org statement and no knowledge of any other subroutine.

; Subroutine constants
VAL_DIVISOR     equ     10              ; total must be divisible by 10
VAL_VALID       equ     1               ; returned for a valid card
VAL_INVALID     equ     0               ; returned for an invalid card

Validate_CC
                aba                     ; A = odd sum + even sum
                tab                     ; B = total
                clra                    ; D = 00:total (16-bit dividend)
                ldx     #VAL_DIVISOR    ; X = 10 (divisor)
                idiv                    ; X = total / 10, D = remainder
                cpd     #0              ; remainder zero?
                bne     ValInvalid      ; no  - not divisible by 10
                ldaa    #VAL_VALID      ; yes - valid card
                rts

ValInvalid      ldaa    #VAL_INVALID    ; invalid card
                rts

;        END of Validate_CC