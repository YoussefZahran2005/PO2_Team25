INCLUDE Irvine32.inc
INCLUDE COAOutput.inc

.data
; Input (T01)
openingBalance WORD 10
received       WORD 4, 0, 6, 2
issued         WORD 3, 20, 1, 2

; Results
netMovement    SDWORD LENGTHOF received DUP(?)
runningBalance SDWORD LENGTHOF received DUP(?)
closingBalance SDWORD ?

; Output labels
openLabel  BYTE "Opening balance: ", 0
recvLabel  BYTE "Received: ", 0
issLabel   BYTE "Issued: ", 0
netLabel   BYTE "Net movements: ", 0
runLabel   BYTE "Running balances: ", 0
closeLabel BYTE "Closing balance: ", 0

.code
main PROC
    ; Stage 1: EBX = running balance, ESI = period index, ECX = 4 periods
    movzx ebx, openingBalance
    mov   esi, 0
    mov   ecx, LENGTHOF received

    ; Stage 2: zero-extend unsigned WORDs, m = received - issued, B = B + m
calc:
    movzx eax, received[esi*2]
    movzx edx, issued[esi*2]
    sub   eax, edx
    mov   netMovement[esi*4], eax
    add   ebx, eax
    mov   runningBalance[esi*4], ebx
    inc   esi
    loop  calc

    ; Stage 3: closing balance = last running balance
    mov   closingBalance, ebx

resultsReady:
    nop

    ; Stage 4: display results
    COA_PrintArray openLabel,  openingBalance, 1, TYPE openingBalance, 0, 0
    COA_PrintArray recvLabel,  received,       LENGTHOF received,       TYPE received,       0, 0
    COA_PrintArray issLabel,   issued,         LENGTHOF issued,         TYPE issued,         0, 0
    COA_PrintArray netLabel,   netMovement,    LENGTHOF netMovement,    TYPE netMovement,    1, 0
    COA_PrintArray runLabel,   runningBalance, LENGTHOF runningBalance, TYPE runningBalance, 1, 0
    COA_PrintArray closeLabel, closingBalance, 1, TYPE closingBalance, 1, 0
    exit
main ENDP
END main
