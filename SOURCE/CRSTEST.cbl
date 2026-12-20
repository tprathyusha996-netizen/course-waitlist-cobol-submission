identification division.
program-id. CRSTEST.
data division.
working-storage section.
copy 'CRSREQ.cpy'.
copy 'CRSRESP.cpy'.
01 expected-status pic x(24).
01 expected-promoted pic x(3).
01 expected-occupied pic 99.
01 expected-waiting pic 99.
01 seed-id pic 99.
01 test-name pic x(40).
01 total-checks pic 999 value 0.
01 failed-checks pic 999 value 0.
procedure division.
    move "Available capacity" to test-name
    perform reset-course
    move "ENROLL" to REQ-ACTION
    move "L01" to REQ-ID
    move "Y" to REQ-ELIG
    move "ENROLLED" to expected-status
    move spaces to expected-promoted
    move 1 to expected-occupied
    move 0 to expected-waiting
    perform check-result
    move "Full capacity and FIFO" to test-name
    perform reset-course
    perform fill-three
    move "ENROLL" to REQ-ACTION
    move "L01" to REQ-ID
    move "Y" to REQ-ELIG
    move "ENROLLED" to expected-status
    move spaces to expected-promoted
    move 4 to expected-occupied
    move 0 to expected-waiting
    perform check-result
    move "ENROLL" to REQ-ACTION
    move "L02" to REQ-ID
    move "Y" to REQ-ELIG
    move "ENROLLED" to expected-status
    move spaces to expected-promoted
    move 5 to expected-occupied
    move 0 to expected-waiting
    perform check-result
    move "ENROLL" to REQ-ACTION
    move "L04" to REQ-ID
    move "Y" to REQ-ELIG
    move "WAITLISTED" to expected-status
    move spaces to expected-promoted
    move 5 to expected-occupied
    move 1 to expected-waiting
    perform check-result
    move "ENROLL" to REQ-ACTION
    move "L03" to REQ-ID
    move "Y" to REQ-ELIG
    move "WAITLISTED" to expected-status
    move spaces to expected-promoted
    move 5 to expected-occupied
    move 2 to expected-waiting
    perform check-result
    move "DROP" to REQ-ACTION
    move "L01" to REQ-ID
    move spaces to REQ-ELIG
    move "DROPPED" to expected-status
    move "L04" to expected-promoted
    move 5 to expected-occupied
    move 1 to expected-waiting
    perform check-result
    move "DROP" to REQ-ACTION
    move "L02" to REQ-ID
    move spaces to REQ-ELIG
    move "DROPPED" to expected-status
    move "L03" to expected-promoted
    move 5 to expected-occupied
    move 0 to expected-waiting
    perform check-result
    move "Duplicate requests" to test-name
    perform reset-course
    perform fill-three
    move "ENROLL" to REQ-ACTION
    move "L01" to REQ-ID
    move "Y" to REQ-ELIG
    move "ENROLLED" to expected-status
    move spaces to expected-promoted
    move 4 to expected-occupied
    move 0 to expected-waiting
    perform check-result
    move "ENROLL" to REQ-ACTION
    move "L01" to REQ-ID
    move "N" to REQ-ELIG
    move "DUPLICATE" to expected-status
    move spaces to expected-promoted
    move 4 to expected-occupied
    move 0 to expected-waiting
    perform check-result
    move "ENROLL" to REQ-ACTION
    move "L02" to REQ-ID
    move "Y" to REQ-ELIG
    move "ENROLLED" to expected-status
    move spaces to expected-promoted
    move 5 to expected-occupied
    move 0 to expected-waiting
    perform check-result
    move "ENROLL" to REQ-ACTION
    move "L03" to REQ-ID
    move "Y" to REQ-ELIG
    move "WAITLISTED" to expected-status
    move spaces to expected-promoted
    move 5 to expected-occupied
    move 1 to expected-waiting
    perform check-result
    move "ENROLL" to REQ-ACTION
    move "L03" to REQ-ID
    move "Y" to REQ-ELIG
    move "DUPLICATE" to expected-status
    move spaces to expected-promoted
    move 5 to expected-occupied
    move 1 to expected-waiting
    perform check-result
    move "DROP" to REQ-ACTION
    move "L01" to REQ-ID
    move spaces to REQ-ELIG
    move "DROPPED" to expected-status
    move "L03" to expected-promoted
    move 5 to expected-occupied
    move 0 to expected-waiting
    perform check-result
    move "Prerequisite failure" to test-name
    perform reset-course
    perform fill-three
    move "ENROLL" to REQ-ACTION
    move "L01" to REQ-ID
    move "N" to REQ-ELIG
    move "PREREQUISITE FAILED" to expected-status
    move spaces to expected-promoted
    move 3 to expected-occupied
    move 0 to expected-waiting
    perform check-result
    move "ENROLL" to REQ-ACTION
    move "L01" to REQ-ID
    move "Y" to REQ-ELIG
    move "ENROLLED" to expected-status
    move spaces to expected-promoted
    move 4 to expected-occupied
    move 0 to expected-waiting
    perform check-result
    move "ENROLL" to REQ-ACTION
    move "L02" to REQ-ID
    move "Y" to REQ-ELIG
    move "ENROLLED" to expected-status
    move spaces to expected-promoted
    move 5 to expected-occupied
    move 0 to expected-waiting
    perform check-result
    move "ENROLL" to REQ-ACTION
    move "L03" to REQ-ID
    move "N" to REQ-ELIG
    move "PREREQUISITE FAILED" to expected-status
    move spaces to expected-promoted
    move 5 to expected-occupied
    move 0 to expected-waiting
    perform check-result
    move "Skip and retain ineligible" to test-name
    perform reset-course
    perform fill-three
    move "ENROLL" to REQ-ACTION
    move "L01" to REQ-ID
    move "Y" to REQ-ELIG
    move "ENROLLED" to expected-status
    move spaces to expected-promoted
    move 4 to expected-occupied
    move 0 to expected-waiting
    perform check-result
    move "ENROLL" to REQ-ACTION
    move "L02" to REQ-ID
    move "Y" to REQ-ELIG
    move "ENROLLED" to expected-status
    move spaces to expected-promoted
    move 5 to expected-occupied
    move 0 to expected-waiting
    perform check-result
    move "ENROLL" to REQ-ACTION
    move "L03" to REQ-ID
    move "Y" to REQ-ELIG
    move "WAITLISTED" to expected-status
    move spaces to expected-promoted
    move 5 to expected-occupied
    move 1 to expected-waiting
    perform check-result
    move "ENROLL" to REQ-ACTION
    move "L04" to REQ-ID
    move "Y" to REQ-ELIG
    move "WAITLISTED" to expected-status
    move spaces to expected-promoted
    move 5 to expected-occupied
    move 2 to expected-waiting
    perform check-result
    move "ELIG" to REQ-ACTION
    move "L03" to REQ-ID
    move "N" to REQ-ELIG
    move "ELIGIBILITY UPDATED" to expected-status
    move spaces to expected-promoted
    move 5 to expected-occupied
    move 2 to expected-waiting
    perform check-result
    move "DROP" to REQ-ACTION
    move "L01" to REQ-ID
    move spaces to REQ-ELIG
    move "DROPPED" to expected-status
    move "L04" to expected-promoted
    move 5 to expected-occupied
    move 1 to expected-waiting
    perform check-result
    move "DROP" to REQ-ACTION
    move "L02" to REQ-ID
    move spaces to REQ-ELIG
    move "DROPPED" to expected-status
    move spaces to expected-promoted
    move 4 to expected-occupied
    move 1 to expected-waiting
    perform check-result
    move "ELIG" to REQ-ACTION
    move "L03" to REQ-ID
    move "Y" to REQ-ELIG
    move "ELIGIBILITY UPDATED" to expected-status
    move "L03" to expected-promoted
    move 5 to expected-occupied
    move 0 to expected-waiting
    perform check-result
    move "Invalid and repeated drops" to test-name
    perform reset-course
    move "DROP" to REQ-ACTION
    move "L99" to REQ-ID
    move spaces to REQ-ELIG
    move "DROP REJECTED" to expected-status
    move spaces to expected-promoted
    move 0 to expected-occupied
    move 0 to expected-waiting
    perform check-result
    move "ENROLL" to REQ-ACTION
    move "L01" to REQ-ID
    move "Y" to REQ-ELIG
    move "ENROLLED" to expected-status
    move spaces to expected-promoted
    move 1 to expected-occupied
    move 0 to expected-waiting
    perform check-result
    move "DROP" to REQ-ACTION
    move "L01" to REQ-ID
    move spaces to REQ-ELIG
    move "DROPPED" to expected-status
    move spaces to expected-promoted
    move 0 to expected-occupied
    move 0 to expected-waiting
    perform check-result
    move "DROP" to REQ-ACTION
    move "L01" to REQ-ID
    move spaces to REQ-ELIG
    move "DROP REJECTED" to expected-status
    move spaces to expected-promoted
    move 0 to expected-occupied
    move 0 to expected-waiting
    perform check-result
    move "ENROLL" to REQ-ACTION
    move "L01" to REQ-ID
    move "Y" to REQ-ELIG
    move "ENROLLED" to expected-status
    move spaces to expected-promoted
    move 1 to expected-occupied
    move 0 to expected-waiting
    perform check-result
    move "Invalid requests" to test-name
    perform reset-course
    move "ENROLL" to REQ-ACTION
    move "L00" to REQ-ID
    move "Y" to REQ-ELIG
    move "INVALID REQUEST" to expected-status
    move spaces to expected-promoted
    move 0 to expected-occupied
    move 0 to expected-waiting
    perform check-result
    move "ENROLL" to REQ-ACTION
    move "LXX" to REQ-ID
    move "Y" to REQ-ELIG
    move "INVALID REQUEST" to expected-status
    move spaces to expected-promoted
    move 0 to expected-occupied
    move 0 to expected-waiting
    perform check-result
    move "ENROLL" to REQ-ACTION
    move "L01" to REQ-ID
    move "Z" to REQ-ELIG
    move "INVALID REQUEST" to expected-status
    move spaces to expected-promoted
    move 0 to expected-occupied
    move 0 to expected-waiting
    perform check-result
    move "DROP" to REQ-ACTION
    move "L01" to REQ-ID
    move "Y" to REQ-ELIG
    move "INVALID REQUEST" to expected-status
    move spaces to expected-promoted
    move 0 to expected-occupied
    move 0 to expected-waiting
    perform check-result
    move "BOGUS" to REQ-ACTION
    move "L01" to REQ-ID
    move spaces to REQ-ELIG
    move "INVALID REQUEST" to expected-status
    move spaces to expected-promoted
    move 0 to expected-occupied
    move 0 to expected-waiting
    perform check-result
    move "ELIG" to REQ-ACTION
    move "L01" to REQ-ID
    move "Y" to REQ-ELIG
    move "INVALID REQUEST" to expected-status
    move spaces to expected-promoted
    move 0 to expected-occupied
    move 0 to expected-waiting
    perform check-result
    move "ENROLL" to REQ-ACTION
    move "L01" to REQ-ID
    move "Y" to REQ-ELIG
    move "ENROLLED" to expected-status
    move spaces to expected-promoted
    move 1 to expected-occupied
    move 0 to expected-waiting
    perform check-result
    display 'TOTAL CHECKS: ' total-checks
    display 'FAILED CHECKS: ' failed-checks
    if failed-checks = 0
        move 0 to return-code
    else
        move 8 to return-code
    end-if
    goback.
fill-three.
    perform varying seed-id from 10 by 1 until seed-id > 12
        move 'ENROLL' to REQ-ACTION
        move 'L' to REQ-ID(1:1)
        move seed-id to REQ-ID(2:2)
        move 'Y' to REQ-ELIG
        move 'ENROLLED' to expected-status
        move spaces to expected-promoted
        compute expected-occupied = seed-id - 9
        move 0 to expected-waiting
        perform check-result
    end-perform.
reset-course.
    initialize CRS-REQUEST
    move 'RESET' to REQ-ACTION
    call 'COURSE' using CRS-REQUEST CRS-RESPONSE.
check-result.
    call 'COURSE' using CRS-REQUEST CRS-RESPONSE
    add 1 to total-checks
    if RESP-STATUS = expected-status
        and RESP-PROMOTED = expected-promoted
        and RESP-OCCUPIED = expected-occupied
        and RESP-WAITING = expected-waiting
        display 'PASS ' total-checks ' ' function trim(test-name)
    else
        add 1 to failed-checks
        display 'FAIL ' total-checks ' ' function trim(test-name)
        display 'EXPECTED: ' expected-status ' ' expected-promoted
            ' ' expected-occupied ' ' expected-waiting
        display 'ACTUAL:   ' RESP-STATUS ' ' RESP-PROMOTED
            ' ' RESP-OCCUPIED ' ' RESP-WAITING
    end-if.
