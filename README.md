\# Assignment 4 – Credit Card Validation (CST8216)



\*\*Status:\*\* Complete. All six cards in `Sec\_301\_CC\_Numbers.txt` validated.

\*\*Result:\*\* VALID = 2, INVALID = 4 (matches the test plan).

Also checked with `CC\_Numbers.txt`: VALID = 4, INVALID = 2.



\## Files

| File | Purpose |

|---|---|

| `CC\_Validation.asm` | Main: loops through the 6 cards, counts valid/invalid, shows results on the HEX displays |

| `Add\_Odd.asm` | In: X = card, B = digit count. Out: A = sum of odd digits (doubled, cross-added) |

| `Add\_Even.asm` | In: X = card, B = digit count. Out: A = sum of even digits |

| `Validate\_CC.asm` | In: A = odd sum, B = even sum. Out: A = 1 if (A + B) is divisible by 10, else 0 |

| `Test Plan for CC\_Validation.docx` | Hand calculations for all six cards |



\## Authors

\- Yuvraj Singh Rautela: main, Add\_Odd, test plan

\- Andrew Mugisa: Add\_Even, Validate\_CC



\## Build

Open `CC\_Validation.asm` in AsmIDE and assemble it. Load the `.s19` file in the Dragon12 simulator and run it.

