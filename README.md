# MASM Mini-Project Submission

## Project Information
- **Project ID:** MASM-P02
- **Project title:** Inventory Movement and Balance Tracker
- **Team number:** 25

## Team Members
| Student name | Student ID | Main contribution |
|---|---|---|
| يوسف عاصم يوسف محمد | 212300710 | TODO |
| محمد يحيى نبيل | 212401719 | TODO |
| عبدالرحمن اشرف ابو حمادي | 211850002 | TODO |
| محمد وليد محمد | 212401295 | TODO |
| شادي عبده محمد عبده | 212400515 | TODO |
| كمال عمرو كمال عبدالمنعم | 212401225 | TODO |

## Application Overview
Computes the net inventory movement and the running inventory balance for four reporting periods, starting from a predefined opening balance. Negative balances are allowed.

## Implementation Summary
Inputs (`openingBalance`, `received`, `issued`) are unsigned `WORD` values; results (`netMovement`, `runningBalance`, `closingBalance`) are `SDWORD` because movements and balances can be negative.

- **Stage 1:** `EBX` holds the running balance (opening balance zero-extended with `MOVZX`), `ESI` is the period index, `ECX = LENGTHOF received` (4) is the loop counter.
- **Stage 2:** one `LOOP` traverses the corresponding arrays with scaled indexed addressing (`received[esi*2]`, `netMovement[esi*4]`). Each quantity is zero-extended to 32 bits with `MOVZX` (so 65535 stays 65535, not -1), then `m = received - issued` (`SUB`) is stored, and `B = B + m` (`ADD`) is stored. The balance is carried between iterations in `EBX`.
- **Stage 3:** `closingBalance` receives the last running balance.
- **Stage 4:** after the `resultsReady` checkpoint, results are printed with the instructor-supplied `COA_PrintArray` helper.

Only permitted instructions are used in the computation: `MOV`, `MOVZX`, `ADD`, `SUB`, `INC`, `LOOP`. Input arrays are never written.

## Build and Execution Instructions
1. Place the Irvine32 files in `C:\Irvine` (or set `Irvine.local.props`, see `Irvine.local.props.example`).
2. Open `COA_MASM_Starter.sln` in Visual Studio 2022.
3. Select **Debug** and **x86**, then **Build > Rebuild Solution**.
4. Run with **Ctrl+F5**. For debugging, set a breakpoint on the `nop` after `resultsReady` and press **F5**.

## Testing Summary
- Public tests passed: 8 / 8 (see `TestReport.md`)
- Public tests failed: 0
- Known limitations: signed values are printed by Irvine's `WriteInt` with a leading `+` on nonnegative numbers (accepted by the output contract).

## AI Assistance Declaration
AI tool used: Claude (Anthropic), via Claude Code. It assisted with explaining the specification, writing and simplifying the MASM implementation, setting up the build environment, running the public tests, and drafting this README and the test report. All team members reviewed the code and can explain it.

## Team Declaration
All team members confirm that they have reviewed the submitted implementation, understand its computational logic, and can explain and modify it during the project discussion.
