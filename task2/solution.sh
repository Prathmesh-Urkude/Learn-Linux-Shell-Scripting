#!/usr/bin/bash

if [[ -z "$1" ]]; then
    echo "Directory path is required as an argument."
    exit 1
fi
if [[ ! -d "$1" ]]; then
    echo "The provided directory does not exist."
    exit 1
fi

log_file="operations.log"

# Count files and directories
files=()
dir_count=0
for item in "$1"/*; do
    if [[ -f "$item" ]]; then
        files+=("$item")
    elif [[ -d "$item" ]]; then 
        ((dir_count++))
    fi
done
echo "Files in the directory: ${#files[@]}" | tee -a "$log_file"
echo "Directories in the directory: $dir_count" | tee -a "$log_file"

largest_file=""
largest_size=0
for file in "${files[@]}"; do
    size=$(stat -c%s "$file")
    if [[ $size -gt $largest_size ]]; then
        largest_size=$size
        largest_file=$(basename "$file")
    fi
done

if [[ -n "$largest_file" ]]; then
    echo "Largest file: $largest_file ($largest_size bytes)" | tee -a "$log_file"
else 
    echo "No files found in the directory." | tee -a "$log_file"
fi


# Backup function for files
backup_files() {
    echo "Backing up files..." | tee -a "$log_file"
    for file in "${files[@]}"; do
        cp "$file" "${file}.bak"
        echo "Created backup: ${file}.bak" | tee -a "$log_file"
    done
    echo "Files have been backed up with .bak extension." | tee -a "$log_file"
}
#------------------------------------

if [[ "${#files[@]}" -gt 0 ]]; then
    read -p "Backup files? (y/n): " backup_choice
    
    if [[ "$backup_choice" == "y" ]]; then
        backup_files
    else 
        echo "Backup skipped." | tee -a "$log_file"
    fi
else
    echo "No files to backup." | tee -a "$log_file"
fi  

echo "---------------------" >> "$log_file"