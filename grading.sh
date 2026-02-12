#!/bin/bash

EXPECTED_OUTPUT_FILENAME=$1
STUDENT_OUTPUT_FILENAME=$2

while read LINE
do
    git clone https://github.com/CSE2307SP26/$LINE.git
    cd $LINE
    git checkout cipher
    git checkout `git rev-list -n 1 --before="2026-02-12 10:00" cipher`
    javac Cipher.java
    java Cipher
    if [[ -f $STUDENT_OUTPUT_FILENAME ]]
    then
        ANSWER=$(cat $STUDENT_OUTPUT_FILENAME)
        SOLUTION=$(cat ../$EXPECTED_OUTPUT_FILENAME)
        if [[ $ANSWER == $SOLUTION ]]
        then
            echo "$LINE: 1"
            cd ..
        else
            echo "$LINE: 0"
            cd ..
        fi
    else
        echo "$LINE: 0"
        cd ..
    fi
    rm -r $LINE
done
