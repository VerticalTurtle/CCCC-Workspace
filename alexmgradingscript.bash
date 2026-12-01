#!/usr/bin/bash
#Simple bash grading script by Alex

#loop control variable
loop=1

#main loop
while [ $loop -eq 1 ]
do
    echo -e "Please enter a numerical score from 0 to 100: \c"
    read input

    if [ $input -ge 90 ]
    then
        echo "You got an A, congrats! :)"
    elif [ $input -ge 80 ]
    then
        echo "You got a B, nice job!"
    elif [ $input -ge 70 ]
    then
        echo "The guy who graduates med school with a C is still a doctor."
    elif [ $input -ge 60 ]
    then
        echo "You got a D, at least it's not an F"
    else
        echo "You got an F, maybe next time will be better."
    fi

    #Continue?
    echo -e "Continue grading? (y/n) \c"
    read yorn
    if [ $yorn = "n" ]
    then
        echo "Hopefully your grade was good"
        loop=0
        fi
done