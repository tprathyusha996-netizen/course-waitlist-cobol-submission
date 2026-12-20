# PowerShell history and local verification

For a fresh run, start with the [README](../README.md). The installation commands below record earlier setup activity. Do not rerun Windows feature changes or install Ubuntu again on a configured machine.

## 1. Saved PowerShell history

These 12 entries come from the project-related portion of the saved PSReadLine history, in order. The personal workspace prefix is replaced by `<workspace>`. The history records commands without timestamps, output or exit codes. It cannot establish which installation attempt succeeded.

### Windows and Ubuntu setup · entries 1–7

```powershell
wsl --status
dism.exe /online /enable-feature /featurename:Microsoft-Windows-Subsystem-Linux /all /norestart
wsl --set-default-version 1
wsl --install -d Ubuntu
wsl -l -v
Get-AppxPackage *Ubuntu* | Select-Object Name, Version, Status
wsl --list --online
```

The first commands checked WSL, requested the Windows subsystem feature and selected WSL1. The last three inspected registered distributions, Ubuntu app packages and distributions available online. A distribution listed online may still need installation.

### Original build · entries 8–10

```powershell
cd "<workspace>\work\project\COBOL-Revised"
wsl -d Ubuntu -u root -- bash run-tests.sh
wsl -d Ubuntu -u root -- ./build/crsmain
```

### Five-seat build · entries 11–12

```powershell
cd ..\..\five\COBOL-Revised
wsl -d Ubuntu -u root -- ./build/crsmain
```

The relative path starts from the original build directory. These development folders are outside the submission ZIP. The five-seat executable had already been compiled before this interactive run.

## 2. Assistant-run setup and verification

The following excerpts come from the assisted PowerShell sessions. Related commands are grouped by purpose. Output formatting, temporary paths and progress checks have been omitted. These sessions ran separately from the 12 saved entries.

### Installation that completed successfully

```powershell
wsl.exe --set-default-version 1
if ($LASTEXITCODE -eq 0) { wsl.exe --install -d Ubuntu --version 1 --no-launch }
wsl.exe -l -v
wsl.exe -d Ubuntu -u root --cd /tmp -- bash -c 'cat /etc/os-release | head -2; apt-get -o Acquire::Retries=1 update && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends gnucobol gcc libc6-dev && cobc -V'
```

Windows listed Ubuntu as version 1. Ubuntu reported 26.04.1 LTS and GnuCOBOL reported 3.2.0. A standalone compilation of a small test program printed `COBOL RUN OK`. No BIOS changes were made.

### Build and test sequence

| Working directory under the workspace | Verified result |
|---|---|
| `work/project/COBOL-Revised` | Original 37 checks and sample comparison passed. |
| `work/review/COBOL-Revised` | 37 checks plus sample and STATUS comparisons passed. |
| `work/five/COBOL-Revised` | 49 checks passed after adding 12 setup checks for five seats. |
| `work/github/COBOL-Revised` | The suite and demo passed after removing JCL. |
| `work/verify-final/course-waitlist-cobol` | Fresh ZIP extraction produced the same output as the included log. |

The first two builds used `wsl.exe -d Ubuntu -u root -- bash run-tests.sh`. The later builds also ran the demo. This was the final verification command from the original workspace.

```powershell
Set-Location work/verify-final/course-waitlist-cobol
wsl.exe -d Ubuntu -u root -- bash -c 'bash run-tests.sh && ./build/crsmain < TESTDATA/DEMO.txt' 2>&1 | Tee-Object -FilePath ../../assessment-run.txt | Select-String 'CHECKS|comparison|PROMOTED L06'
if ($LASTEXITCODE -ne 0) {exit 1}
```

The log captured 49 passed checks, zero failures, two matching comparisons and promotion of L06 after L01 dropped. See [actual output](Test-Results.txt). The Linux root option reflects the original session. An ordinary Ubuntu user with project write access can run the tests.

### What the runner executes inside Ubuntu

These are Bash commands from [run-tests.sh](../run-tests.sh). They compile the service with both drivers and compare actual output against the expected fixtures.

```bash
#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")"
mkdir -p build
cobc -Wall -debug -x -free -I COPYBOOK -o build/crstest SOURCE/CRSTEST.cbl SOURCE/COURSE.cbl
cobc -Wall -debug -x -free -I COPYBOOK -o build/crsmain SOURCE/CRSMAIN.cbl SOURCE/COURSE.cbl
build/crstest
build/crsmain < TESTDATA/INPUT.txt > build/actual.txt
diff -u TESTDATA/EXPECTED.txt build/actual.txt
echo 'CLI sample comparison: PASS'

build/crsmain < TESTDATA/STATUS.txt > build/status.txt
diff -u TESTDATA/STATUS-EXPECTED.txt build/status.txt
echo 'STATUS comparison: PASS'
```

## 3. Commands typed inside the COBOL program

These inputs came from the candidate’s shared terminal transcript. PowerShell does not save them as shell commands. Paste artifacts were removed. The first pasted STATUS had no separate output in the transcript.

| Original session | Five-seat session |
|---|---|
| ENROLL L01 Y | ENROLL L01 Y |
| ENROLL L01 Y | ENROLL L02 Y |
| ENROLL L05 N | ENROLL L03 Y |
| DROP L01 | ENROLL L04 Y |
| ENROLL L01 Y | ENROLL L05 Y |
| | ENROLL L06 Y |
| | STATUS |
| | drop L02 |
| | DROP L02 |
| | STATUS |
| | ENROLL L101Y |
| | ENROLL L99Y |

The lowercase drop failed. The uppercase drop promoted L06 and the next STATUS showed five occupied seats. This manual run dropped L02, whereas the automated demo drops L01. See [observed results](Acceptance-Checklist.md).

## 4. Reproduce the final run from the ZIP

Extract the archive and open PowerShell in the directory containing `run-tests.sh`. Run the following commands there. They do not depend on the original development folders.

```powershell
wsl.exe -l -v
wsl.exe -d Ubuntu -- cobc -V
wsl.exe -d Ubuntu -- bash run-tests.sh
if ($LASTEXITCODE -ne 0) { throw 'Test run failed' }
wsl.exe -d Ubuntu -- bash -c './build/crsmain < TESTDATA/DEMO.txt'
wsl.exe -d Ubuntu -- ./build/crsmain
```

The last command starts an empty interactive session. Enter STATUS to inspect the roster. Press Ctrl+D on an empty line to return to PowerShell.
