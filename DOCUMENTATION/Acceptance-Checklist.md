# Acceptance checklist

## Automated verification

The [execution log](Test-Results.txt) records 49 passing service checks, zero failures and two matching CLI comparisons. Each numbered check compares status, promoted ID, occupied count and waiting count. The 49 include 12 setup enrollments across four scenarios.

## Assessment criteria and evidence

| Assessment criterion | Evidence |
|---|---|
| 1. Available capacity and prerequisites | 001 and 020–026 cover success and prerequisite refusal. |
| 2. Full course and duplicates | 002–010 fill the course and queue learners. 011–019 exercise duplicate requests. |
| 3. FIFO promotion | 002–010 queue L04 before L03 and verify promotion by arrival order. |
| 4. Ineligible learners | 027–037 and the STATUS comparison check skipping, retention and restored eligibility. |
| 5. Repeated drops and invalid input | 038–042 cover drops and re-enrollment. 043–049 check malformed requests and subsequent valid enrollment. |
| 6. Automated tests | [CRSTEST](../SOURCE/CRSTEST.cbl) exercises the service. [The runner](../run-tests.sh) compares both sample and STATUS output. Calls are sequential. |
| 7. AI use | [Prompt record](AI-Prompt-Record.md) distinguishes AI work, candidate decisions and manual observations. |

## Manual verification by the candidate

The following observations come from PowerShell output the candidate shared. The earlier and final builds ran in separate sessions.

| Session | Input and observed behavior |
|---|---|
| Earlier build | Repeating ENROLL L01 Y returned DUPLICATE. ENROLL L05 N failed the prerequisite. After DROP L01, a new ENROLL L01 Y succeeded. |
| Five-seat build | L01 through L05 enrolled. L06 waited. Lowercase drop L02 returned INVALID REQUEST. Uppercase DROP L02 removed L02 and promoted L06. |
| Five-seat roster | STATUS showed 05 occupied, 00 available, L01, L03, L04, L05 and L06 enrolled, nobody waiting and L06 in promotion history. |
| Five-seat input validation | ENROLL L101Y and ENROLL L99Y returned INVALID REQUEST. Both lack a separator before the eligibility flag. |

The automated tests and expected outputs were AI-assisted. The manual runs demonstrate selected behavior. They do not establish that the candidate independently reviewed every source change.
