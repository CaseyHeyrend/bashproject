#!/bin/bash

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
MAGENTA='\033[1;35m'
NC='\033[0m' # No Color

# Rock Paper Scissors, you against the computer.
# TODO: Put your name here: Casey Heyrend

#script global variables to hold choices
computer_choice=-1
user_choice=-1

# generates the computer response
compute_computer_choice () {
	computer_choice=$(( ( RANDOM % 3 ) + 1 ))
	#  TODO: Write the logic to print the computer's choice after it is generated.
	#  This will be a series of if and else if statements checking for each possible computer choice.
	if (( computer_choice == 1 )); then
	   echo  "Computer chose Rock"
	elif (( computer_choice == 2 )); then
	   echo "Computer chose Paper"
	elif (( computer_choice == 3 )); then
	   echo "Computer chose Scissors"
	fi
}

# prints the users selection
print_user_choice () {
	#  TODO: Write the logic to print the player's  response after it is selected by the player.
	#  This will be a series of if and else if statements checking for each possible user choice, like the computer choice.
	if (( user_choice == 1 )); then
	   echo " You chose Rock"
	elif (( user_choice == 2 )); then
	   echo " You chose Paper"
	elif (( user_choice == 3 )); then
	   echo " You chose Scissors"
	fi
}

# decide who won the round.
compute_winner () {
	# Easiest to check if it is a tie first.  Then check every other possible combination of choices
	# TODO: Finish the series of elif statements to check the remaining choices of player and computer.
	if (( user_choice == computer_choice )); then
              echo -e "${YELLOW}You tied. Try again${NC}"
        elif (( user_choice == 1 && computer_choice == 3  )); then
              echo -e "${GREEN}You win!${NC}"
	elif (( user_choice == 2 && computer_choice == 1  )); then
               echo -e "${GREEN}You win!${NC}"
	elif (( user_choice == 3 && computer_choice == 2  )); then
               echo -e "${GREEN}You win!${NC}"
	else
	    echo -e "${RED}Computer Wins!${NC}"
        fi
}

# looping in while loop until 4 is pressed and then if breaks out of loop.

# TODO: write loop logic which then will end with the done statement below.

# TODO: Prompt player for choices and read in player selection.
	# Check for "Done" selection and handle that input
	# TODO: call each of the three functions you have finished above in the first order.
	
	while true;
	do
	echo ""
	echo -e "${MAGENTA}Choose your hand:${NC}"
	echo -e "${BLUE}1. Rock${NC}"
	echo -e "${BLUE}2. Paper${NC}"
	echo -e "${BLUE}3. Scissors${NC}"
	echo -e "${RED}4. Done${NC}"

	read -p "Enter choice [1-4]:" user_choice

	# Check for being done
	if (( user_choice == 4 )); then
	break
	fi

	# Game Begins
	if (( user_choice < 1 || user_choice > 4 )); then
	   echo "Invalid choice. Try Again."
	   continue
	fi

	# the functions
	print_user_choice
	compute_computer_choice
	compute_winner

done

echo "Thanks for playing, goodbye."
