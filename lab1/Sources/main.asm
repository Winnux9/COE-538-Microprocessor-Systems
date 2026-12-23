;********************************************************************
;* Lab 1 Program                                                    *
;*                                                                  *
;* This program mutiplies two 8 bit numbers and                     *
;* puts the result in the 'PRODUCT' location.                       *
;* Author: Winnux Ocampo                                            *
;********************************************************************
                                                  
; export symbols
            XDEF Entry, _Startup  ; export ‘Entry’ symbol
            ABSENTRY Entry        ; for absolute assembly: mark
                                  ; this as applicat. entry point
; Include derivative-specific definitions
            INCLUDE 'derivative.inc'
;********************************************************************
;* Code section                                                     *
;********************************************************************
            ORG $3000
            
MULTIPLICAND    FCB 5               ; First Digit Student Number (8-bit value)
MULTIPLIER      FCB 3               ; Last Digit Student Number (8-bit value)
PRODUCT         RMB 2               ; Result of multiplication (16-bit value)
;********************************************************************
;* The program starts here                                          *
;********************************************************************
            ORG $4000
            
Entry:
_Startup:
            LDAA MULTIPLICAND     ; Get the first number into Accumulator A
            LDAB MULTIPLIER       ; Get the second number into Accumulator B
            MUL                   ; Multiplies A and B and places in Accumulator D
            STD PRODUCT           ; Store the product
            SWI                   ; Break to the monitor
;********************************************************************
;* Interrupt Vectors                                                *
;********************************************************************
            ORG $FFFE
            FDB Entry ; Reset Vector