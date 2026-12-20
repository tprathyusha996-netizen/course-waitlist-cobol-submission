# Design specification

## Objective and scope

Allocate seats fairly for one course offering. A learner can enroll once, drop a seat or wait for the next vacancy. The service promotes the earliest eligible learner when a seat opens.

**In scope** — Enrollment, duplicate prevention, drops, waitlist promotion and eligibility changes. The optional `STATUS` command makes the outcome visible during manual testing.

**Outside scope** — A web interface, course catalog, multi-term registration, payments, identity integration and deployment. No starter project was available, so the implementation uses the assessment’s in-memory CLI option.

## Assumptions and design choices

| Choice | Reason |
|---|---|
| Five seats | Makes it possible to demonstrate a full course and a waiting learner with six requests. The assessment leaves the capacity open. |
| Learner IDs L01–L99 | A fixed table gives each learner one slot. With all five seats occupied, up to 94 other learners can wait. |
| Caller-supplied eligibility | Y means the prerequisite is met. N means it is unmet. This keeps academic-record verification outside the service. |
| Skip and retain | A temporarily ineligible learner keeps the original ticket so others can take a vacancy without erasing that learner’s priority. |

## Service boundary and data contract

`CRSMAIN` parses each command. `COURSE` owns the roster and makes all registration decisions. `CRSTEST` calls the same service directly, so the business rules can be tested separately from input parsing.

| Copybook | Fields | Contract |
|---|---|---|
| CRSREQ.cpy | Action X(8), ID X(3), eligibility X(1) | IDs L01–L99. ENROLL and ELIG require Y or N. DROP has no flag. STATUS has no arguments. |
| CRSRESP.cpy | Status X(24), promoted ID X(3), occupied and waiting counts PIC 99 | A blank promoted ID means no promotion. Counts reflect the completed request. |

RESET clears the session at startup and between test scenarios. The CLI rejects public RESET requests. STATUS prints a snapshot without changing the roster.

## Business rules and invariants

### Enrollment and capacity

Each slot is empty, enrolled or waiting. Occupied seats equal the number of enrolled slots and cannot exceed capacity. Available seats equal capacity minus occupied seats. The service counts waiting slots separately.

A duplicate leaves the existing record unchanged. For a new learner, N fails even when seats remain. With Y, the service assigns a free seat or issues the next queue ticket. It rejects ticket overflow before changing the queue.

### Drops and FIFO promotion

Only an enrolled learner may drop. A valid drop clears the slot and permits later re-enrollment. The eligible waiter with the lowest ticket takes the vacancy, regardless of learner ID. Invalid requests and repeated drops leave the roster and queue unchanged.

`ELIG` updates waiting learners only. If no waiter qualifies, the seat stays open. Restoring eligibility triggers promotion immediately when space is available. One promotion per request suffices because a drop releases one seat and an eligibility change affects one learner.

### Session reporting

`STATUS` lists current enrollment, the queue in ticket order and each promoted learner once in first-promotion order. A later drop removes the learner from the roster but preserves the promotion history for that session.

## Storage, concurrency and trade-offs

One process handles commands sequentially in COBOL working storage. There are no concurrent writers or persistent transactions to lock. Promotion scans the roster once. Displaying the queue may require repeated scans, a bounded cost that avoids maintaining a second queue structure.

See the [acceptance checklist](Acceptance-Checklist.md) for test coverage and [limitations](Limitations.md) for operational risks.
