#!/bin/bash
#Simple bash magic 8-ball script by Alex

# Our responses (I absolutely just copied these from the example)

MESSAGE[1]="It is certain"
MESSAGE[2]="It is decidedly so"
MESSAGE[3]="Without a doubt"
MESSAGE[4]="Yes, definitely"
MESSAGE[5]="You may rely on it"
MESSAGE[6]="As I see it, yes"
MESSAGE[7]="Most likely"
MESSAGE[8]="Outlook good"
MESSAGE[9]="Yes"
MESSAGE[10]="Signs point to yes"
MESSAGE[11]="Reply hazy try again"
MESSAGE[12]="Ask again later"
MESSAGE[13]="Better not tell you now"
MESSAGE[14]="Cannot predict now"
MESSAGE[15]="Concentrate and ask again"
MESSAGE[16]="Don't count on it"
MESSAGE[17]="My reply is no"
MESSAGE[18]="My sources say no"
MESSAGE[19]="Outlook not so good"
MESSAGE[20]="Very doubtful"

# The main loop
while [ "$ANSWER" != "2" ]
do
    tput setaf 2
    echo -e "***** MAGIC 8-BALL *****"
    echo -e "[1]. Give the ball a shake?"
    echo -e "[2]. Exit"

    read ANSWER

    case $ANSWER in
        1)  NUM=$(seq 1 20 | sort -R | head -1)
            tput setaf 1
            echo -e "Shaking the ball now.....\n\n"
            sleep 1
            tput setaf 5
            echo -e "${MESSAGE[$NUM]}\n\n" ;;
        2)  continue ;;
        *)  echo -e "Invalid option. Please try again.\n\n" ;;
    esac
done

tput setaf 7
echo -e "Exiting Magic 8-Ball. Goodbye!\n\n"