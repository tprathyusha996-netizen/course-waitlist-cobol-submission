identification division.
program-id. COURSE.
data division.
working-storage section.
01 seat-limit pic 99 value 05.
01 roster.
   02 learner occurs 99 times.
      03 learner-state pic x.
      03 eligible pic x.
      03 ticket pic 9(9) comp-3.
01 occupied pic 99 value 0.
01 serial-no pic 9(9) comp-3 value 0.
01 idx binary-long.
01 scan-idx binary-long.
01 candidate binary-long.
01 best-ticket pic 9(9) comp-3.
01 shown-id pic 99.
01 promotion-log.
   02 promoted-count pic 99.
   02 promoted-id pic 99 occurs 99 times.
   02 seen-before pic x occurs 99 times.
01 free-seats pic 99.
01 queue-position pic 99.
01 last-ticket pic 9(9) comp-3.
linkage section.
copy 'CRSREQ.cpy'.
copy 'CRSRESP.cpy'.
procedure division using CRS-REQUEST CRS-RESPONSE.
main.
    initialize CRS-RESPONSE
    evaluate true
      when REQ-ACTION = 'RESET'
        initialize roster promotion-log
        move 0 to occupied serial-no
        move 'RESET' to RESP-STATUS
      when REQ-ACTION = 'STATUS' and REQ-ID = spaces
          and REQ-ELIG = space
        perform show-status
        move 'STATUS' to RESP-STATUS
      when other
        perform validate-request
    end-evaluate
    move occupied to RESP-OCCUPIED
    perform varying scan-idx from 1 by 1 until scan-idx > 99
        if learner-state(scan-idx) = 'W'
            add 1 to RESP-WAITING
        end-if
    end-perform
    goback.
validate-request.
    move 'INVALID REQUEST' to RESP-STATUS
    if REQ-ID(1:1) not = 'L' or REQ-ID(2:2) is not numeric
        exit paragraph
    end-if
    compute idx = function numval(REQ-ID(2:2))
    if idx < 1 or idx > 99 exit paragraph end-if
    evaluate REQ-ACTION
      when 'ENROLL'
        if REQ-ELIG = 'Y' or 'N' perform enroll-learner end-if
      when 'DROP'
        if REQ-ELIG = space perform drop-learner end-if
      when 'ELIG'
        if REQ-ELIG = 'Y' or 'N'
            if learner-state(idx) = 'W'
                move REQ-ELIG to eligible(idx)
                move 'ELIGIBILITY UPDATED' to RESP-STATUS
                perform promote-learner
            end-if
        end-if
    end-evaluate.
enroll-learner.
    evaluate true
      when learner-state(idx) = 'E' or 'W'
        move 'DUPLICATE' to RESP-STATUS
      when REQ-ELIG = 'N'
        move 'PREREQUISITE FAILED' to RESP-STATUS
      when occupied < seat-limit
        move 'Y' to eligible(idx)
        move 'E' to learner-state(idx)
        add 1 to occupied
        move 'ENROLLED' to RESP-STATUS
      when serial-no = 999999999
        move 'QUEUE LIMIT' to RESP-STATUS
      when other
        add 1 to serial-no
        move serial-no to ticket(idx)
        move 'Y' to eligible(idx)
        move 'W' to learner-state(idx)
        move 'WAITLISTED' to RESP-STATUS
    end-evaluate.
drop-learner.
    if learner-state(idx) not = 'E'
        move 'DROP REJECTED' to RESP-STATUS
        exit paragraph
    end-if
    initialize learner(idx)
    subtract 1 from occupied
    move 'DROPPED' to RESP-STATUS
    perform promote-learner.
promote-learner.
    if occupied >= seat-limit exit paragraph end-if
    move 0 to candidate
    move 999999999 to best-ticket
    perform varying scan-idx from 1 by 1 until scan-idx > 99
        if learner-state(scan-idx) = 'W' and eligible(scan-idx) = 'Y'
            if candidate = 0 or ticket(scan-idx) < best-ticket
                move scan-idx to candidate
                move ticket(scan-idx) to best-ticket
            end-if
        end-if
    end-perform
    if candidate not = 0
        move 'E' to learner-state(candidate)
        move 0 to ticket(candidate)
        add 1 to occupied
        if seen-before(candidate) not = 'Y'
            add 1 to promoted-count
            move candidate to promoted-id(promoted-count)
            move 'Y' to seen-before(candidate)
        end-if
        move candidate to shown-id
        move 'L' to RESP-PROMOTED(1:1)
        move shown-id to RESP-PROMOTED(2:2)
    end-if.

show-status.
    compute free-seats = seat-limit - occupied
    display 'COURSE REGISTRATION STATUS'
    display 'Total seats: ' seat-limit '  Occupied: ' occupied
        '  Available: ' free-seats
    display 'ENROLLED STUDENTS'
    if occupied = 0 display '(none)' end-if
    perform varying idx from 1 by 1 until idx > 99
        if learner-state(idx) = 'E'
            move idx to shown-id
            display 'L' shown-id
        end-if
    end-perform
    display 'WAITLISTED STUDENTS'
    display 'Position  Student  Eligible'
    move 0 to last-ticket queue-position
    perform forever
        move 0 to candidate
        perform varying idx from 1 by 1 until idx > 99
            if learner-state(idx) = 'W' and ticket(idx) > last-ticket
                if candidate = 0 or ticket(idx) < best-ticket
                    move idx to candidate
                    move ticket(idx) to best-ticket
                end-if
            end-if
        end-perform
        if candidate = 0 exit perform end-if
        move best-ticket to last-ticket
        add 1 to queue-position
        move candidate to shown-id
        display queue-position '        L' shown-id '      '
            eligible(candidate)
    end-perform
    if queue-position = 0 display '(none)' end-if
    display 'PROMOTED STUDENTS (CURRENT SESSION)'
    if promoted-count = 0 display '(none)' end-if
    perform varying idx from 1 by 1 until idx > promoted-count
        display 'L' promoted-id(idx)
    end-perform.
