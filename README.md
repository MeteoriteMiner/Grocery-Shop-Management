# Grocery Shop Management System

A fully interactive grocery shop management system written in **8086 Assembly (MASM)**, running as a DOS console application. Customers browse four product categories, add items to a running total, check out with change calculation, and may receive tiered coupon discounts. An admin panel (PIN-protected) allows live price updates for all 30 products.

The program uses DOS interrupt `INT 21H` for all I/O, a word array for dynamic pricing, and subroutines (`show_price`, `get_quantity`) for modular arithmetic display and input handling.

## What's inside

The single source file `CSE341_PROJECT_FINAL.asm` implements the full shop flow:

**Customer flow:**
- 4 product categories: Staple Foods, Spices & Condiments, Dairy Products, Dry Snacks & Packaged Foods
- 6 items per category (30 items total) with prices stored in a word array
- Quantity input per item; running total accumulates across the session
- Checkout: displays total bill, accepts cash, calculates and displays change

**Coupon system:**
- Eligible customers receive a discount code after checkout
- Three tiers: 100 tk, 220 tk, or 350 tk off based on total spend

**Admin panel:**
- PIN-protected login (default PIN: `1234`)
- Select any product by number and enter a new price — updated live for all subsequent purchases

**Key assembly concepts demonstrated:**
- Register manipulation (AX, BX, CX, DX, SI)
- `INT 21H` DOS interrupts for keyboard input and character output
- Arithmetic: MUL for billing, DIV for price digit display
- Conditional jumps (`JE`, `JNE`, `JMP`) for menu navigation
- `LOOP` for digit-by-digit number display
- `PROC`/`ENDP` subroutines with `CALL`/`RET`

## Results

| Feature | Status |
|---|---|
| Category & item navigation | ✅ |
| Quantity input & billing | ✅ |
| Cash & change calculation | ✅ |
| Coupon system | ✅ |
| Admin PIN login | ✅ |
| Live price update | ✅ |

## Running it

**Recommended: EMU8086**
```
1. Open EMU8086
2. File → Open → CSE341_PROJECT_FINAL.asm
3. Compile → Run
```

**MASM + DOSBox:**
```
masm CSE341_PROJECT_FINAL.asm;
link CSE341_PROJECT_FINAL.obj;
CSE341_PROJECT_FINAL.exe
```

**TASM + DOSBox:**
```
tasm CSE341_PROJECT_FINAL.asm
tlink CSE341_PROJECT_FINAL.obj
CSE341_PROJECT_FINAL.exe
```

## Credits

Built by Anirban Saha — as a course project for CSE341 (Microprocessors & Assembly Language) at BRAC University.
