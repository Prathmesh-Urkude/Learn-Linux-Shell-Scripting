#!/usr/bin/bash

file="student.txt"

# Function to add a student
Add_student() {
    declare -A student
    read -p "Enter student ID: " student[id]
    read -p "Enter student name: " student[name]
    read -p "Enter student marks: " student[marks]

    if [[ -z ${student[id]} || -z ${student[name]} || -z ${student[marks]} ]]; then
        echo "All fields are required. Please try again."
        return
    fi
    if ! [[ ${student[marks]} =~ ^[0-9]+$ ]]; then
        echo "Marks must be a number."
        return
    fi

    if [[ ${student[marks]} -gt 100 ]]; then
        echo "Marks should be between 0 and 100."
        return
    fi

    if [[ ${student[marks]} -ge 90 ]]; then
        student[grade]="A"
    elif [[ ${student[marks]} -ge 75 ]]; then
        student[grade]="B"
    elif [[ ${student[marks]} -ge 60 ]]; then
        student[grade]="C"
    elif [[ ${student[marks]} -ge 40 ]]; then
        student[grade]="D"
    else
        student[grade]="F"
    fi

    [[ ${student[grade]} == "F" ]] && student[result]="Fail" || student[result]="Pass"

    echo "${student[id]},${student[name]},${student[marks]},${student[grade]},${student[result]}" >> "$file"
    echo "Student added successfully!"
    echo "------------------------------"
}

# Function to search for a student
Search_student() {
    read -p "Enter student ID to search: " id

    if [[ -z $id ]]; then
        echo "Student ID is required. Please try again."
        return
    fi

    if ! [[ -f $file ]]; then
        echo "No students found."
        return
    fi
    found=false
    while IFS=',' read -r student_id student_name student_marks student_grade student_result; do
        if [[ $student_id == $id ]]; then
            echo "ID: $student_id"
            echo "Name: $student_name"
            echo "Marks: $student_marks"
            echo "Grade: $student_grade"
            echo "Result: $student_result"
            found=true
            return
        fi
    done < "$file"

    if [[ $found == false ]]; then 
        echo "Student with ID $id not found."
    fi
    echo "------------------------------"
}

# Function to show all students
Show_all_students() {
    if ! [[ -f $file ]]; then
        echo "No students found."
        return
    fi
    
    printf "\n%-10s %-20s %-10s %-10s %-10s\n" \
        "ID" "Name" "Marks" "Grade" "Result"
    echo "----------------------------------------------------------------------------"

    while IFS=',' read -r student_id student_name student_marks student_grade student_result; do
        printf "%-10s %-20s %-10s %-10s %-10s\n" \
            "$student_id" "$student_name" "$student_marks" "$student_grade" "$student_result"
    done < "$file"
    echo "------------------------------"
}

# Main menu loop
while true; do
    echo "------------------------------"
    echo "1. Add student"
    echo "2. Search student"
    echo "3. Show all students"
    echo "4. Exit"

    read -p "Choose an option: " option

    case $option in
        1) Add_student;;
        2) Search_student;;
        3) Show_all_students;;
        4) break;;
        *) echo "Invalid option. Please try again.";;
    esac
done