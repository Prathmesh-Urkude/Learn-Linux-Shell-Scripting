Linux Learning Task 1: System Information Dashboard

## Objective

Create a Bash script that collects and displays system information while practicing fundamental shell scripting concepts.

## Concepts Covered

* Shebang (`#!/bin/bash`)
* Variables
* User Input (`read`)
* String Operations
* Conditional Statements (`if`, `else`)
* Functions
* Output Redirection (`>`, `>>`)

## Task Requirements

Create a Bash script that performs the following actions:

1. Verify that the script is running in the Bash shell.
2. Ask the user to enter their name.
3. Store the entered name in a variable.
4. Create a function named `greet()` that displays a greeting message.
5. Display the following information:

   * User's name
   * Current date and time
   * Current shell
   * Current working directory

6. Calculate and display the length of the user's name.
7. Use a conditional statement:

   * If the name length is greater than 5, display "Long name".
   * Otherwise, display "Short name".

8. Check whether the user's name starts with the letter 'A' or 'a':

   * If true, display a special welcome message.
   
9. Generate a report containing all collected information.
10. Save the report to a file named `report.txt`.

## Expected Learning Outcomes

After completing this task, you should be able to:

* Write and execute Bash scripts.
* Work with variables and user input.
* Create and call functions.
* Use conditional logic and logical operators.
* Perform basic string manipulation.
* Redirect output to files.

## Example Output

Enter your name: Prathmesh

Hello Prathmesh

Current Date: Mon Jun 10 10:30:15 IST 2026
Current Shell: /bin/bash
Current Directory: /home/user

Name Length: 9
Long name

Report saved to report.txt
