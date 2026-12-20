# Limitations and follow-up risks

## Operating limits

- **Input format.** Commands must be uppercase and space-separated, with at most 256 characters per line. Blank lines are ignored. Longer records and nonstandard whitespace are unsupported.
- **Waitlist withdrawal.** A waiting learner cannot withdraw through `DROP`. Marking a learner ineligible retains the queue entry.
- **Session lifetime.** Exiting clears the roster, queue and promotion history. The session report cannot serve as a permanent audit trail.

## Risks if the scope changes

- Changing the [capacity or ID range](Design-Specification.md) requires matching changes to the test fixtures and boundary checks.
- Shared access would require atomic updates across enrollment, seat release and promotion to prevent duplicate assignments or overbooking.

## Verification limits

The [local run](Test-Results.txt) passed despite `_FORTIFY_SOURCE` redefinition warnings from the build toolchain. Other compilers were not tested. The suite checks observable results and counts across selected scenarios. It does not exhaust every possible sequence of requests.
