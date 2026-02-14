#!/bin/bash

read -p "Enter your marks:" marks

if [ "$marks" -ge 90 ]; then
	echo "Your grade is A+"
elif [ "$marks" -ge 75 ]; then
	echo "Your grade is A"
elif [ "$marks" -ge 50 ]; then
	echo "Your garde is B"
else
	echo "You have failed" 
fi
