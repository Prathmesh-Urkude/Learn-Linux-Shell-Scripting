Safe File Management Utility

## Objective

Create a Bash script named `solution.sh` that safely manages files within the `./shell_lab` directory.

## Concepts Covered

* Arrays
* File Management
* Loops
* Conditional Statements
* Functions
* Parameters
* Command-Line Arguments
* Output Redirection
* Logical Operators

## Requirements

1. Accept a directory path as a command-line argument.

   Example:

   ```
   ./solution.sh ./shell_lab
   ```

2. Validate input:

   * Ensure a directory argument is provided.
   * Ensure the specified directory exists.

3. Store all filenames in an array.

4. Display:

   * Total number of files
   * Total number of directories
   * Largest file in the directory

5. Create a function:

   ```
   backup_file()
   ```

   This function should create a backup copy of a file using the format:

   ```
   filename.bak
   ```

6. Ask the user:

   ```
   Backup all files? (y/n)
   ```

   * If user enters 'y', create backups for all files.
   * If user enters 'n', skip backup creation.

7. Log all actions to:

   ```
   operations.log
   ```

   Use append redirection:

   ```
   >>
   ```

8. If the directory contains no files, display:

   ```
   No files found
   ```

## Sample Test Area

Create the test environment:

```
mkdir ./shell_lab

touch ./shell_lab/file1.txt
touch ./shell_lab/file2.txt

mkdir ./shell_lab/testdir
```

## Expected Features

* Argument validation
* Directory existence check
* File storage using arraysStudent Record Manager

## Description

This Bash script manages student records using a text file.

## Features

1. Add Student

   * Enter Student ID, Name, and Marks.
   * Validates marks (0-100).
   * Saves records to students.txt.

2. Search Student

   * Search for a student using Student ID.
   * Displays student details, grade, and result.

3. Show All

   * Displays all student records stored in students.txt.

4. Exit

   * Terminates the program.

## File Used

students.txt

## Record Format

ID,Name,Marks

Example:
101,John,85
102,Alice,92

## Grade Calculation

Marks >= 90 : Grade A
Marks >= 75 : Grade B
Marks >= 60 : Grade C
Marks < 60  : Grade D

## Result Calculation

Marks >= 40 : Pass
Marks < 40  : Fail

## Concepts Used

* Associative Arrays
* Functions
* User Input
* Conditionals
* Arithmetic Operations
* String Operations
* Ternary-style Logic
* File Handling
* Parameters

## How to Run

1. Open terminal in the project folder.

2. Make the script executable:

   chmod +x student_manager.sh

3. Run the script:

   ./student_manager.sh

## Menu Options

1. Add Student
2. Search Student
3. Show All
4. Exit

* Loop-based file processing
* Function-based backup mechanism
* Logging using output redirection
* User interaction through input prompts
* Safe operation within the specified directory only
