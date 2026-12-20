# Course waitlist | AI conversation history

This chronological record draws on the initial *Mainframe Implementation* chat and the follow-up project chat. Quoted prompts are selected candidate excerpts, with original spelling. The responses and decisions are summarized. Account details, local paths and unrelated messages are omitted.

## 1. Choosing the scope and technology

> Check this.. can we do this using mainframes?

The assistant proposed a COBOL service, an in-memory roster and optional JCL. The assessment allowed a small command-line implementation if no starter was provided. No starter was available in the supplied materials. The project therefore covers one offering, enrollment, dropping and waitlist promotion. The initial two-seat limit made it easy to demonstrate a full class. The assessment did not prescribe that number.

## 2. Replacing the original test approach

> For automated yesting, can you use mainframe stuff like xobol or jcl?

The first proposal used Python to test the command line. The candidate asked for a COBOL-based alternative and requested the revised package. The assistant separated [COURSE](../SOURCE/COURSE.cbl) from [CRSMAIN](../SOURCE/CRSMAIN.cbl) so [CRSTEST](../SOURCE/CRSTEST.cbl) could call the same service directly. Shared copybooks define the request and response. The [shell runner](../run-tests.sh) compiles both programs and checks printed output. Python is unnecessary to build or run the project.

The first authoring environment lacked a compiler. The initial test expectations were therefore provisional until the local run.

## 3. Establishing a working local build

> ask for powershell acces on this system and compelte the steps please

The candidate authorized local setup without BIOS changes. The assistant installed Ubuntu under WSL1, installed GnuCOBOL and verified a small program. After retrieving the revised archive, the assistant ran the two-seat version. All 37 service checks and the original CLI comparison passed. The [PowerShell record](PowerShell-History.md) distinguishes saved shell commands from assisted setup.

## 4. Reviewing assessment requirements and delivery

> i dont have a mainframe environment

The assistant checked the assessment PDF. The CLI fallback fit the available materials. No z/OS execution was required for that fallback. The separate scorecard was unavailable, so the review used the PDF criteria and assigned no score. The candidate later reported a recruiter request for public Git hosting. Publication remained a separate decision from local verification.

## 5. Clarifying prerequisites and queue behavior

> how prerquisties are failed?

The assistant explained that the caller supplies Y or N. A new request with N fails even if there is space. A learner who becomes ineligible after joining the queue keeps the original ticket. A drop skips that learner and promotes the eligible waiter with the earliest ticket. Restoring eligibility can immediately fill an open seat. These choices are documented in the [design specification](Design-Specification.md).

## 6. Making the roster visible with STATUS

> alright.. how to see list of students under each category.. like.. enrolled.. waiting.. promoted?

The first interface printed each transaction result. After seeing a promotion, the candidate wanted to inspect the whole course. The assistant proposed two approaches.

| Option | Decision and reason |
|---|---|
| LIST ENROLLED, LIST WAITING and LIST PROMOTED | Set aside. Three commands would require separate requests to compare the lists. |
| STATUS | Recommended and approved. One read-only command displays all three lists and seat counts at the same point in the session. |

> go ahead and do it please

The assistant added the command to CRSMAIN and the roster display to COURSE. This optional feature supports manual verification. It does not change queue priority or allocate seats.

- **Enrolled** shows current seat holders. Occupied plus available must equal capacity.
- **Waiting** shows ticket order, position and eligibility, including skipped learners.
- **Promoted** lists each learner once in order of first promotion during the session. A learner can appear in both enrolled and promoted. A later drop removes the enrollment but preserves that history until reset.

The assistant added [STATUS inputs](../TESTDATA/STATUS.txt) and [expected output](../TESTDATA/STATUS-EXPECTED.txt). The fixture checks an empty roster, invalid arguments, queue order and retained history. L09 joins before L03 but becomes ineligible. L03 is promoted first. After L03 drops, L09 becomes eligible and fills the vacancy. This tests the distinction between queue order and current eligibility. The 37 original checks and both output comparisons passed at this stage.

## 7. Revising capacity and checking the boundary

> can we increase seats to 20?

> wait, keep it 5

The second request superseded the first before the capacity change was applied. The implemented limit went from two to five. Twenty was a proposal only. The assistant updated the service, fixtures, test driver and documentation. Four scenarios each gained three setup checks, raising the count from 37 to 49 across the same seven scenarios.

The [demo](../TESTDATA/DEMO.txt) enrolls L01 through L05, queues L06 and drops L01. L06 takes the open seat. The [execution log](Test-Results.txt) records 49 passes, no failures and two matching output comparisons.

## 8. Candidate testing and feedback

The candidate shared PowerShell output from two builds. In the earlier build, duplicate enrollment and prerequisite failure were rejected, and re-enrollment after a drop succeeded. The assistant noticed the original working directory and directed the candidate to the five-seat build.

In the five-seat session, the candidate dropped **L02**, while the automated demo drops **L01**. In both cases L06 was promoted. The candidate’s STATUS output showed five occupied seats, zero available, an empty queue and L06 in promotion history. The candidate also confirmed that lowercase input and malformed enrollment requests returned INVALID REQUEST.

The assistant suggested case-insensitive commands and more detailed errors. Neither change was implemented. The current interface expects uppercase commands. See [manual observations](Acceptance-Checklist.md).

## 9. Hosting and removing untested templates

> we will keep this private for now

The project was uploaded to a private repository. The assistant discussed browser-based execution and automated GitHub workflows as options. Neither was configured. The recorded tests ran locally.

> then remove unnecessary files like jcl .. verify locally and then overwrite/change in github account too...

The candidate removed the optional JCL approach from scope. The assistant removed three untested job templates, revised the documentation and reran the suite and demo locally before updating the private repository. No IBM compiler or mainframe execution is claimed.

## 10. Preparing the evidence

> can you prepare the deliverables mentioned in the assessment pdf?

> you documention didnt cover all the powershell commands history specific to this project??

> did this cover the discussion we have over status feature?

The assistant prepared the submission bundle, checked a fresh extraction against the recorded output and added the project-specific PowerShell history. The candidate then requested a fuller account of the STATUS decision and approved this chronology. The [AI prompt record](AI-Prompt-Record.md) provides a shorter decision summary.

**Scope of verification.** AI assisted with implementation, expected outputs, test execution and documentation. The candidate selected design changes and demonstrated specific behaviors in the terminal. The supplied evidence does not establish independent source review of every change.
