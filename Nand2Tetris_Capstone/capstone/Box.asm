// Box.asm
// Draws a 32x20 box.
// Black when any key is pressed.
// White when no key is pressed.

(LOOP)

    // Check keyboard 24576
    @KBD
    D=M
    @BLACK
    D;JNE

(WHITE)
    @color
    M=0
    @DRAW
    0;JMP

(BLACK)
    @color
    M=-1

(DRAW)

    // Starting address (SCREEN + 45*32 = 17824)
    @16384
    D=A
    @addr
    M=D

    // Height = 20 rows
    @20
    D=A
    @rows
    M=D

(ROW_LOOP)

    // Load color
    @color
    D=M

    // Draw first 16 pixels
    @addr
    A=M
    M=D

    // Draw second 16 pixels
    A=A+1
    M=D

    // Move to next screen row (addr += 32)
    @addr
    D=M
    @32
    D=D+A
    @addr
    M=D

    // rows--
    @rows
    MD=M-1
    @ROW_LOOP
    D;JGT

    // Repeat forever
    @LOOP
    0;JMP