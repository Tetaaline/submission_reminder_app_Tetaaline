#!/bin/bash
# User's name input
read -p "Enter the name: " Name

# chekcs if name is not empty
if [[ -z $Name ]]; then
    echo "Name can't be empty. Use a valid name."
    exit 1
fi

# checks if the name contains only alphabets
if [[ ! "$Name" =~ ^[a-zA-Z]+$ ]]; then
    echo "Incorrect. Alphabetic characters only."
    exit 1
fi

# Change name to lowercase and create directory
Name=$(echo "$Name" | tr '[:upper:]' '[:lower:]')
directory="submission_reminder_$Name"
mkdir -p "$directory"

submission_file="$directory/assets/submissions.txt"
conf_file="$directory/config/config.env"

# Checking if the directory exists
if [[ ! -d "$directory" ]]; then
    echo "Directory '$directory' doesn't exist."
    exit 1
fi

# Asks the user for assignment name and remaining days
read -p "Enter assignment name: " Assign
read -p "Enter days remaining : " Remaining_Days

# Validate user inputs
if [[ -z "$Assign" ]]; then
    echo "Provide a valid input.Assigment name can't be empty."
    exit 1
fi

if [[ -z "$Remaining_Days" ]]; then
    echo "Number of remaining days can't be empty."
    exit 1
fi

Remaining_Days=$(echo "$Remaining_Days" | xargs)

if [[ ! "$Assign" =~ ^[a-zA-Z\ ]+$ ]]; then
    echo "Invalid assignment name. Assignment should only have letters and spaces."
    exit 1
fi

if [[ ! $Remaining_Days =~ ^[0-9]+$ ]]; then
    echo "Days remaining should be a positive not negative."
    exit 1
fi

matching_assignment=$(grep -i ", *$Assign," "$submission_file" | awk -F, '{print $2}' | head -n1 | xargs)
if [[ -z "$matching_assignment" ]]; then
    echo "No match for assignment found in submissions.txt."
    exit 1
fi

cat <<EOF > "$conf_file"
# Config file for submission reminder app
ASSIGNMENT="$Assign"
DAYS_REMAINING=$Remaining_Days
EOF

read -p "Select (y/n) to run the app;ication: " run

if [[ "$run" =~ ^[Yy]$ ]]; then
    echo "Running this application"
    cd "$directory"
    ./startup.sh
else
    echo "You can run the application by executing $directory/app/reminder.sh and execute ./startup.sh"
fi