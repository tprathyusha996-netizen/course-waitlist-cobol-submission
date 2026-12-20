# AI prompt and use record
This is a record of the actual conversation and AI-generated work, not a claim of candidate independent verification.

| Actual user prompt | AI response / decision | Disposition and files | Verification |
|---|---|---|---|
| Check this.. can we do this using mainframes? | Suggested COBOL/JCL and in-memory tables under CLI fallback. | Accepted as design direction; COURSE.cbl, design spec. | Compared with PDF scope and fallback. |
| Keep it simple and help me understand.. on how to test this after you build everything? | Suggested simple inputs, FIFO scenarios and automated PASS/FAIL checks. | Accepted; test data, CRSTEST. | Expected outcomes reviewed against acceptance criteria; runtime pending. |
| You start working on this project and give complete package.. like xode documentation.. everything.. dont miss anything from assessment instructions.. how much time you need ? I dont have access to laptop? | Initial package used Python for black-box tests. | Subsequently rejected Python dependency at user request; replaced with COBOL test driver. | Revised shell syntax checked; compilation blocked. |
| For automated yesting, can you use mainframe stuff like xobol or jcl? | Proposed callable COURSE, COBOL test driver, copybooks, JCL templates. | Accepted direction; SOURCE and COPYBOOK files, with JCL subsequently removed. | Reviewed shared request/response layout and expected status/counts; native JCL not tested. |
| Alright give me revised package | Generated revised code and documentation. | AI-authored draft, candidate review pending. | bash -n passed; run-tests.sh stopped because cobc missing. |

| “you downnload.. i didnt download anything” and the request to verify WSL, compiler and project tests | Retrieved the revised ZIP and ran bash run-tests.sh on Ubuntu under WSL1. | Used the COBOL-only version. No source edits were needed. | Earlier run: exit 0, 37 checks passed and the sample matched. |
| “i dont have a mainframe environment” and “do it..” in response to the assessment review offer | Compared the supplied PDF with the service, tests and documents. | Updated README, design, checklist, limitations and test evidence. Kept JCL optional because the PDF permits a CLI when no starter is supplied. | Checked that promotion selects the lowest eligible ticket and that CRSTEST verifies promoted ID, status and both counts. |

Earlier compilation failures describe the initial authoring environment. The later local run supersedes them. AI generated the implementation and tests and assisted with execution and review. These results do not establish independent candidate review.

## Candidate decisions and verification

The candidate requested COBOL-based tests in place of Python, selected five seats, requested a roster view and removed untested JCL. The [manual observations](Acceptance-Checklist.md) record the candidate's PowerShell runs. The initial 37-check results below describe the earlier two-seat version. The [current log](Test-Results.txt) covers the five-seat build.

[Chronological discussion and STATUS alternatives](AI-Conversation-History.md)

## Roster display
Prompt: “alright.. how to see list of students under each category.. like.. enrolled.. waiting.. promoted?” Follow-up: “go ahead and do it please”. Accepted one STATUS command instead of several LIST commands. AI updated COURSE, CRSMAIN, test fixtures and run-tests.sh. The original 37 checks and both output comparisons passed. The new comparison covers empty lists, invalid arguments, queue ordering, eligibility, drops and retained promotion history.

## Capacity revision
“can we increase seats to 20?” was superseded by “wait, keep it 5”. Used five seats in COURSE and updated CRSTEST, CLI fixtures and documentation. Four scenarios each verify three setup enrollments in addition to the original 37 checks. See Test-Results.txt for verification.

## Submission cleanup
Prompt excerpt: "remove unnecessary files like jcl .. verify locally". Removed the three untested JCL templates and updated the README and limitations. Earlier JCL references document the initial design only. The retained GnuCOBOL test suite checks the service and compares both CLI fixtures.

## Assessment packaging

Prompt: “can you prepare the deliverables mentioned in the assessment pdf?” AI organized the existing implementation, documented the service contract and mapped the supplied test evidence to the assessment criteria. The source and fixtures were retained. The package was checked by extracting it and running the test runner and demo.
