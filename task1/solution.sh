#!/usr/bin/bash

if [ -n "$BASH_VERSION" ]; then
	echo "Running in Bash"
	echo "Bash version: $BASH_VERSION"
else
	echo "Not running in Bash"
fi

read -p "Enter your name:" name
if [ -z "$name" ]; then
	echo "Error: Name is required." >&2
	exit 1
fi

greet(){
 	if [[ $name == [Aa]* ]]; then
    		echo "Special Welcome, $name! Your name starts with A."
	else
    		echo "Hello, $name!"
	fi
}
{
	greet

	echo "Username: $USER"
	echo "Date: $(date)"
	echo "Current shell: $SHELL"
	echo "Current directory: $(pwd)"

	echo "Name length: ${#name}"

	if [ "${#name}" -gt 5 ]; then
		echo "Long name"
	else 
		echo "Short name"
	fi

	
	echo "------------------"
} | tee -a report.txt
