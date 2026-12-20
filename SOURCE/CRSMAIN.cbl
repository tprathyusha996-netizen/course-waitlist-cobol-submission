identification division.
program-id. CRSMAIN.
environment division.
input-output section.
file-control.
    select requests assign to keyboard
        organization is line sequential.
data division.
file section.
fd requests.
01 request-line pic x(256).
working-storage section.
copy 'CRSREQ.cpy'.
copy 'CRSRESP.cpy'.
01 eof-flag pic 9 value 0.
01 action-token pic x(256).
01 id-token pic x(256).
01 elig-token pic x(256).
01 extra-token pic x(256).
procedure division.
    initialize CRS-REQUEST
    move 'RESET' to REQ-ACTION
    call 'COURSE' using CRS-REQUEST CRS-RESPONSE
    open input requests
    perform until eof-flag = 1
        read requests
            at end move 1 to eof-flag
            not at end perform process-line
        end-read
    end-perform
    close requests
    move 0 to return-code
    goback.
process-line.
    move spaces to action-token id-token elig-token extra-token
    unstring function trim(request-line) delimited by all space
        into action-token id-token elig-token extra-token
    end-unstring
    if action-token = spaces exit paragraph end-if
    if action-token = 'STATUS' and id-token = spaces
        initialize CRS-REQUEST
        move 'STATUS' to REQ-ACTION
        call 'COURSE' using CRS-REQUEST CRS-RESPONSE
        exit paragraph
    end-if
    if function length(function trim(action-token)) > 8
        or function length(function trim(id-token)) not = 3
        or function length(function trim(elig-token)) > 1
        or extra-token not = spaces or action-token = 'RESET'
        display 'INVALID REQUEST' exit paragraph
    end-if
    move action-token to REQ-ACTION
    move id-token to REQ-ID
    move elig-token to REQ-ELIG
    call 'COURSE' using CRS-REQUEST CRS-RESPONSE
    if RESP-STATUS = 'INVALID REQUEST'
        display 'INVALID REQUEST'
    else
        display function trim(RESP-STATUS) ' ' REQ-ID
        if RESP-PROMOTED not = spaces
            display 'PROMOTED ' RESP-PROMOTED
        end-if
    end-if.
