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
