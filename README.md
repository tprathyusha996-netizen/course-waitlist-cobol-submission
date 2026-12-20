# Course waitlist | GnuCOBOL

One course has five seats. When a seat opens, the earliest eligible learner on the waitlist gets it. Each run starts with an empty roster. The assessment allows a small in-memory application when no starter is provided. No starter accompanied the materials available for this implementation.

## Run the assessment

Tested with GnuCOBOL 3.2.0 on Ubuntu 26.04.1 LTS under WSL1. Extract the ZIP and open a terminal in the folder containing `run-tests.sh`. On Ubuntu, install the dependencies once.

```bash
sudo apt update
sudo apt install -y gnucobol gcc libc6-dev diffutils
cobc -V
```

Build both programs, run the checks, then replay the six-learner demo.

```bash
bash run-tests.sh
./build/crsmain < TESTDATA/DEMO.txt
```

From PowerShell with Ubuntu already installed, use the following commands in the same folder.

```powershell
wsl -d Ubuntu -- bash run-tests.sh
wsl -d Ubuntu -- bash -c "./build/crsmain < TESTDATA/DEMO.txt"
```

A successful test run exits with code 0, reports 049 checks and 000 failures, and prints PASS for both the CLI sample and STATUS comparisons. The demo fills five seats, queues L06, drops L01 and promotes L06. The final roster contains L02 through L06.

## Try a session

Start `./build/crsmain` in Ubuntu or `wsl -d Ubuntu -- ./build/crsmain` in PowerShell. Enter one uppercase command per line. Press Ctrl+D on a blank line to end the session.

| Command | Effect |
|---|---|
| `ENROLL L01 Y` | Request a seat. Use N to test prerequisite failure. |
| `DROP L01` | Release an enrolled learner’s seat and check the queue. |
| `ELIG L06 N` | Mark a waiting learner ineligible. Use Y to restore eligibility. |
| `STATUS` | Show counts, roster, FIFO queue and students promoted this session. |

## Deliverables

| Assessment item | Where to look |
|---|---|
| Runnable service, CLI and focused tests | [Service](SOURCE/COURSE.cbl), [CLI](SOURCE/CRSMAIN.cbl), [test driver](SOURCE/CRSTEST.cbl), [copybooks](COPYBOOK/), [fixtures](TESTDATA/) and [test runner](run-tests.sh) |
| Design and assumptions | [Design specification](DOCUMENTATION/Design-Specification.md) |
| AI prompts, decisions and verification | [AI use record](DOCUMENTATION/AI-Prompt-Record.md), [AI conversation history](DOCUMENTATION/AI-Conversation-History.md), [coverage and manual observations](DOCUMENTATION/Acceptance-Checklist.md), [execution log](DOCUMENTATION/Test-Results.txt) |
| Setup and execution | Commands above and [PowerShell history](DOCUMENTATION/PowerShell-History.md) |
| Limitations and follow-up risks | [Limitations](DOCUMENTATION/Limitations.md) |
