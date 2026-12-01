#!/bin/bash
# A simple Yahtzee script based on Ainsworth's, but by Alex

roll () {
    DICE1=$(seq 1 6 | sort -R | head -1)
    DICE2=$(seq 1 6 | sort -R | head -1)
    DICE3=$(seq 1 6 | sort -R | head -1)
    DICE4=$(seq 1 6 | sort -R | head -1)
    DICE5=$(seq 1 6 | sort -R | head -1)
}

main() {
    DONE=0
    TRIES=0

    while [[ "$DONE" = "0" ]]
    do
        roll
        TRIES=$((TRIES+1))
        echo "Dice rolls: $DICE1 $DICE2 $DICE3 $DICE4 $DICE5"

        if [[ ("$DICE1" = "$DICE2") && ("$DICE2" = "$DICE3") && ("$DICE3" = "$DICE4") && ("$DICE4" = "$DICE5") ]] 
        then
            echo "Yahtzee!"
            DONE=1
            echo "This took $TRIES tries this time."

        else
            echo "Oof."
        fi
    done
}

main