# Assignment 4 – Credit Card Validation (CST8216)

**Status:** Complete. All six cards in `Sec_301_CC_Numbers.txt` validated.
**Result:** VALID = 2, INVALID = 4 (matches the test plan).
Also checked with `CC_Numbers.txt`: VALID = 4, INVALID = 2.

## Files
| File | Purpose |
|---|---|
| `CC_Validation.asm` | Main: loops through the 6 cards, counts valid/invalid, shows results on the HEX displays |
| `Add_Odd.asm` | In: X = card, B = digit count. Out: A = sum of odd digits (doubled, cross-added) |
| `Add_Even.asm` | In: X = card, B = digit count. Out: A = sum of even digits |
| `Validate_CC.asm` | In: A = odd sum, B = even sum. Out: A = 1 if (A + B) is divisible by 10, else 0 |
| `Test Plan for CC_Validation.docx` | Hand calculations for all six cards |

## Authors
- Yuvraj Singh Rautela: main, Add_Odd, test plan
- Andrew Mugisa: Add_Even, Validate_CC

## Build
Open `CC_Validation.asm` in AsmIDE and assemble it. Load the `.s19` file in the Dragon12 simulator and run it.
