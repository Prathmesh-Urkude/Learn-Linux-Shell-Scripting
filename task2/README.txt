# Safe File Management Utility

Task 2: Safe File Management Utility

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
* File storage using arrays
* Loop-based file processing
* Function-based backup mechanism
* Logging using output redirection
* User interaction through input prompts
* Safe operation within the specified directory only
