# Project Test Report — MASM-P02

Each test was run independently by replacing only the three input declarations, rebuilding and executing (Debug / x86, Irvine32).

| Test | Result | Observed results / notes |
|---|---|---|
| T01 | Pass | Net: 1 -20 5 0 · Running: 11 -9 -4 -4 · Closing: -4 · `T01_ConsoleOutput.png`, `T01_DebuggerEvidence.png` |
| T02 | Pass | Net: 0 0 0 0 · Running: 0 0 0 0 · Closing: 0 · `T02_ConsoleOutput.png`, `T02_DebuggerEvidence.png` |
| T03 | Pass | Net: 65535 ×4 · Running: 131070 196605 262140 327675 · Closing: 327675 · `T03_ConsoleOutput.png`, `T03_DebuggerEvidence.png` |
| T04 | Pass | Net: -65535 ×4 · Running: -65535 -131070 -196605 -262140 · Closing: -262140 · `T04_ConsoleOutput.png`, `T04_DebuggerEvidence.png` |
| T05 | Pass | Net: 0 0 0 0 · Running: 100 100 100 100 · Closing: 100 · `T05_ConsoleOutput.png`, `T05_DebuggerEvidence.png` |
| T06 | Pass | Net: 1 -1 1 -1 · Running: 1 0 1 0 · Closing: 0 · `T06_ConsoleOutput.png`, `T06_DebuggerEvidence.png` |
| T07 | Pass | Net: -5 -5 20 -20 · Running: 5 0 20 0 · Closing: 0 · `T07_ConsoleOutput.png`, `T07_DebuggerEvidence.png` |
| T08 | Pass | Net: 65535 -65534 -1 0 · Running: 98303 32769 32768 32768 · Closing: 32768 · `T08_ConsoleOutput.png`, `T08_DebuggerEvidence.png` |

**Passed: 8 · Failed: 0 · Not run: 0**

Notes:
- Nonnegative signed values are displayed with a leading `+` (e.g. `+11`) by Irvine32 `WriteInt`; accepted by the common output contract.
- Input arrays were verified unchanged at `resultsReady` (only read by the program).
- Problems found during development: an early version used `CMP`/`TEST` and custom procedures for formatting; these were removed to satisfy the instruction-set restrictions.
