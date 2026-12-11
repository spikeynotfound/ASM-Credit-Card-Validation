; CC_Validation.asm
;
#include C:\68HCS12\registers.inc
;
; Author(s):            Yuvraj Singh Rautela, Andrew Mugisa
; Student Number(s):    041251390,  041190496
; Date:                 08 Dec 2026
;
; Purpose:      Credit Card Number Validation
;               Reads six 4-digit Crazy Haley's Pizza credit card numbers
;               (Sec_301_CC_Numbers.txt), validates each one with the Luhn
;               algorithm using the subroutines Add_Odd, Add_Even and
;               Validate_CC, then shows the number of VALID cards (left HEX
;               display) and INVALID cards (right HEX display).
;
; Register use: X  - passed to subroutines as pointer to the current card
;               Y  - pointer to the current card (subroutines never change Y)
;               A,B,X are destroyed by the subroutines, so main protects the
;               Odd sum on the stack while Add_Even runs.

; Address Constants - Do NOT change
STORAGE1        equ     $1000                   ; Storage starts here for original cards
FINALRESULTS    equ     $1030                   ; Final number of valid and invalid cards
PROGRAMSTART    equ     $2000                   ; Executable code starts here

; Hardware Configuration - Complete the Constant values
; HEX display digits are selected by pulling the matching PTP bit LOW
DIGIT3_PP0      equ    %00000111                ; HEX Display MSB (left most digit)  - PP0 low
DIGIT0_PP3      equ    %00001110                ; Display LSB (right most digit)     - PP3 low


; Program Constants - Do not change these values
NUMBERSOFCARDS  equ     6                       ; Six Cards to process
NUMDIGITS       equ     4                       ; Each Card has 4 digits

; You may add other Constant here if needed



; DO NOT CHANGE THE DELAY_VALUE; OTHERWISE THE VALUES WILL INCORRECTLY BE DISPLAYED
; IN THE SIMULATOR
DELAY_VALUE     equ     64                      ; HEX Display Multiplexing Delay

                org STORAGE1                    ; Note: a Label cannot be placed
Cards                                           ; on same line as org statement
#include        Sec_301_CC_Numbers.txt          ; substitute the appropriate file name here.
EndCards


; Do not change this code.
; Place your results here as you loop through your solution
                org  FINALRESULTS
InvalidResult   ds      1                       ; Count of Invalid CARDs processed
ValidResult     ds      1                       ; Count of Valid CARDs processed
; end of do not change
CardsLeft       ds      1                       ; main's loop counter: cards still to validate

                org     ProgramStart
                lds     #ProgramStart           ; Stack used to protect values
; --- Your code starts here
                clr     ValidResult             ; results must start at 0 so a
                clr     InvalidResult           ; File -> Reset -> Go gives same answer
                ldaa    #NUMBERSOFCARDS
                staa    CardsLeft               ; six cards to process
                ldy     #Cards                  ; Y = first card

CardLoop        tfr     y,x                     ; X = pointer to current card
                ldab    #NUMDIGITS              ; B = number of digits
                jsr     Add_Odd                 ; A = sum of odd digits
                psha                            ; protect odd sum (Add_Even destroys A)

                tfr     y,x                     ; X = pointer to current card again
                ldab    #NUMDIGITS              ; B = number of digits
                jsr     Add_Even                ; A = sum of even digits
                tab                             ; B = even sum
                pula                            ; A = odd sum

                jsr     Validate_CC             ; A = 1 valid, 0 invalid
                tsta                            ; store the result
                beq     CardInvalid
                inc     ValidResult             ; valid   - count it
                bra     NextCard
CardInvalid     inc     InvalidResult           ; invalid - count it

NextCard        ldab    #NUMDIGITS              ; move Y to the next card
                aby
                dec     CardsLeft               ; one less card to validate
                bne     CardLoop                ; until all six are validated

; Do not change and code below here
Finished        jsr     Config_HEX_Displays
Display         ldaa    ValidResult
                ldab    #DIGIT3_PP0             ; Select MSB
                jsr     Hex_Display             ; Display the value
                ldaa    #DELAY_VALUE
                jsr     Delay_ms                ; Delay for DELAY_VALUE milliseconds
                ldaa    InValidResult
                ldab    #DIGIT0_PP3             ; Select LSB
                jsr     Hex_Display             ; Display the value
                ldaa    #DELAY_VALUE
                jsr     Delay_ms                ; Eelay for DELAY_VALUE milliseconds
                bra     Display                 ; Endless loop


; Filenames without a "C:\68HCS12\Lib\" path MUST be placed in the SOURCE FOLDER
#include Add_Odd.asm                            ; you write this one
#include Add_Even.asm                           ; you write this one
#include Validate_CC.asm                        ; you write this one
#include Config_HEX_Displays.asm                ; provided to you - no changes permitted
#include Hex_Display.asm                        ; provided to you - no changes permitted
#include C:\68HCS12\Lib\Delay_ms.asm            ; Library File    - no changes permitted

                end

************************* No Code Past Here ****************************
