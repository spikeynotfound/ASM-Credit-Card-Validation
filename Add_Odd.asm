; Add_Odd.asm
; Author(s):            Yuvraj Singh Rautela, Andrew Mugisa
; Student Number(s):    041251390, 041190496
; Date:                 08 Dec 2026
;
; Purpose:              Add the ODD numbered digits (1st, 3rd, 5th ...) of a
;                       credit card number. Each odd digit is doubled first. If
;                       the doubled value is 10 or more it is "cross-added"
;                       (tens digit + units digit) before being added to the sum.
;                       Example: 9 x 2 = 18 -> 1 + 8 = 9
;
; Preconditions:        X = pointer to the FIRST digit of the credit card number
;                           (pass by reference); one digit per byte, value 0-9
;                       B = total number of digits on the card (pass by value)
;
; Notes:                Iteration is used so any number of digits is supported.
;                       The running sum must fit in 8 bits (card up to ~28 digits).
;                       The card data is not modified.
;                       Doubling is done with asla (shift left = multiply by 2).
;
; Postcondition:        A = sum of the doubled / cross-added odd digits
;                       A, B, X and CCR are destroyed
;                       Y is NOT changed
;
; Subroutine has no org statement and no knowledge of any other subroutine.

; Subroutine constants
ODD_STEP        equ     2               ; distance between odd numbered digits
ODD_TEN         equ     10              ; a doubled value >= 10 must be cross-added

; Subroutine temporary storage (placed BEFORE the access label)
OddSum          ds      1               ; running sum of odd digits

Add_Odd
                clr     OddSum          ; sum = 0
                tstb                    ; any digits on the card?
                beq     OddDone         ; no - sum stays 0

OddLoop         ldaa    0,x             ; A = odd numbered digit
                asla                    ; A = digit x 2
                cmpa    #ODD_TEN        ; two digit result?
                blo     OddAdd          ; no  - use as is
                suba    #ODD_TEN        ; yes - A = units digit (LSB)
                inca                    ;       + tens digit (MSB is always 1)
OddAdd          adda    OddSum          ; add to running sum
                staa    OddSum
                leax    ODD_STEP,x      ; point to the next odd digit
                subb    #ODD_STEP       ; two fewer digits left to look at
                bhi     OddLoop         ; more than zero left (unsigned) - repeat

OddDone         ldaa    OddSum          ; return the sum in A
                rts


;        END of Add_Odd

