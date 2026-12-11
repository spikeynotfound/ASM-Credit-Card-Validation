; Add_Even.asm
; Author(s):            Yuvraj Singh Rautela, Andrew Mugisa
; Student Number(s):    041251390, 041190496
; Date:                 08 Dec 2026
;
; Purpose:              Add the EVEN numbered digits (2nd, 4th, 6th ...) of a
;                       credit card number. Even digits are added as they are
;                       (no doubling, no cross-adding).
;                       Example: card 1438 -> 4 + 8 = 12
;
; Preconditions:        X = pointer to the FIRST digit of the credit card number
;                           (pass by reference); one digit per byte, value 0-9
;                       B = total number of digits on the card (pass by value)
;
; Notes:                Iteration is used so any number of digits is supported,
;                       including an odd number of digits.
;                       The running sum must fit in 8 bits (card up to ~56 digits).
;                       The card data is not modified.
;
; Postcondition:        A = sum of the even numbered digits
;                       A, B, X and CCR are destroyed
;                       Y is NOT changed
;
; Subroutine has no org statement and no knowledge of any other subroutine.

; Subroutine constants
EVEN_STEP       equ     2               ; distance between even numbered digits

; Subroutine temporary storage (placed BEFORE the access label)
EvenSum         ds      1               ; running sum of even digits

Add_Even
                clr     EvenSum         ; sum = 0
                tstb                    ; any digits on the card?
                beq     EvenDone        ; no - sum stays 0
                leax    1,x             ; skip digit 1: X -> 2nd digit
                decb                    ; one less digit left to look at
                beq     EvenDone        ; card had only 1 digit - no even digits

EvenLoop        ldaa    0,x             ; A = even numbered digit
                adda    EvenSum         ; add to running sum (no doubling)
                staa    EvenSum
                leax    EVEN_STEP,x     ; point to the next even digit
                subb    #EVEN_STEP      ; two fewer digits left to look at
                bhi     EvenLoop        ; more than zero left (unsigned) - repeat

EvenDone        ldaa    EvenSum         ; return the sum in A
                rts

;        END of Add_Even