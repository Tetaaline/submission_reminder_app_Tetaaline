
Submission Reminder App
This shell-based application helps instructors keep track of student assignment submissions and send reminders to those who haven’t submitted yet. It’s built with simplicity in mind and includes two key scripts:

create_environment.sh: Sets up the full directory structure and initializes the app.

copilot_shell_script.sh: Lets you update assignment details and re-run the reminder logic.

Getting Started
1. Clone the Repository
Start by cloning the project to your local machine:

bash
git clone https://github.com/your-username/submission_reminder_app.git
cd submission_reminder_app
2. Set Up the Environment
Run the setup script to create your personalized app directory:

bash
./create_environment.sh
You’ll be asked to enter your name. Once you do, a folder named submission_reminder_{yourName} will be created with everything the app needs:

config/config.env – stores assignment name and deadline

assets/submissions.txt – sample student submission records

modules/functions.sh – logic to check who hasn’t submitted

app/reminder.sh – runs the reminder check

startup.sh – launches the app

All shell scripts are automatically made executable, so you’re ready to go.

Running the App
To check which students haven’t submitted their work:

bash
cd submission_reminder_{yourName}
./startup.sh
You’ll see:

The current assignment name

How many days are left

A list of students who still need to submit

Updating Assignment Details
Need to switch to a different assignment? Use the copilot script:

bash
./copilot_shell_script.sh
You’ll be prompted to:

Enter your name again

Provide the new assignment name

Enter the number of days remaining

The script will update the config.env file and optionally run the app again with the new details.


App Structure
Here’s what the generated directory looks like:

Code
submission_reminder_{yourName}/
  app/
    reminder.sh
  modules/
    functions.sh
  assets/
    submissions.txt
  config/
    config.env
  startup.sh
