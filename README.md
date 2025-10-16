Submission Reminder App
This application is shell based, it assists an instructor in tracking the submission of assignments by the students and remind incomplete learners to submit assignments. It is made in a simple way and has two major scripts:

1.createenvironment.sh: Installs the entire directory structure and configures the app.

2.copilotshellscript.sh: allows you to update assignment information and re-explicit assignment logic.

A.Getting Started
Clone the Repository
To start cloning the project into your local machine:

Set Up the Environment
Install the set up script to build your own application directory:

B.Run the script
./createenvironment.sh
You will be requested to fill in your name. After that, a folder called submissionreminderyourName will appear and all that the app requires will be present:

config/config.env - includes the name of assignment and the deadline.

assets/submissions.txt - sample student submissions records.

modules/functions.sh - logic to examine the non submitters.

app/reminder.sh - executes the reminder check.

startup.sh - launches the app

All shell scripts are automatically made executable hence you are good to go.

C.Running the App
Checking who did not submit his work:

cd submissionreminder{Name}
./startup.sh
You'll see:

The current assignment name

How many days are left

A list of students that remain to be submitted.

D.Modifying Assignment Detail.
Have to change to some other assignment? Use the copilot script:

bash
./copilotshellscript.sh
You'll be prompted to:

Enter your name again

Give the new assignment name.

Key in the number of days to go.

The script will automatically update the config.env file and there is option to restart the app with the updated information as well.

App Structure
The directory generated has the following appearance:

Code
submissionreminder_{yourName}/
app/
reminder.sh
modules/
functions.sh
assets/
submissions.txt
config/
config.env
startup.sh
