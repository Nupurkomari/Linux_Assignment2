#!/bin/bash


N1=$1
N2=$2

if [ $N1 -gt $N2 ] ; then
	echo "First number is greater"
elif [ $N1 -lt $N2 ] ; then
	echo "Second number is greater"
else 
	echo "Both numbers are equal"
fi
