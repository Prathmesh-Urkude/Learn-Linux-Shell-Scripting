Student Record Manager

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
101,John,85,B,Pass
102,Alice,92,A,Pass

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
