#!/bin/bash

read -p "Please enter your age:" AGE

if [ $AGE -ge 18 ] ; then

	echo "You are eligible to vote."
else 
	echo "You are not eligible to vote."
fi



