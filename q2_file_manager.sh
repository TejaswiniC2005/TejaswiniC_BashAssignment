#!/bin/bash
#----------------------------------------------------------
#Script Name:q2_file_manager.sh
#Description:File and Directory Manager
#Author :Tejaswini C
#----------------------------------------------------------

while true
do
echo "======================================================"
echo "          FILE & DIRECTORY MANAGER                    "
echo "======================================================"
echo "1. List files in current directory"
echo "2. Create a new directory"
echo "3. Create a new file"
echo "4. Delete a file"
echo "5. Rename a file"
echo "6. Search for a file"
echo "7. Count files and directories"
echo "8. Exit"
echo "======================================================"
read -p "Enter your choice: " choice

case $choice in

    1)
    echo "Listing files in current directory....."
    ls -lh
    ;;

    2)
    read -p "Enter directory name: " dirname

        if [ -d "$dirname" ]; then
            echo "Directory already exists."
        else
            mkdir "$dirname"
            echo "Directory created successfully."
        fi
        ;;

    3)
    read -p "Enter file name: " filename

        if [ -f "$filename" ]; then 
            echo "File already exists."
        else
            touch "$filename"
            echo "File created successfully."
        fi
        ;;

    4)
    read -p "Enter file name to delete: " filename

        if [ -f "$filename" ]; then
            read -p "Are you sure you want to delete this file? (y/n): " confirm
            if [ "$confirm" = "y" ]; then
                rm "$filename"
                echo "File deleted successfully."
            else
                echo "Deletion cancelled."
                fi
        else
            echo "File does not exist."
        fi
        ;;

    5)
    read -p "Enter current file name: " oldname

                if [ -f "$oldname" ]; then
                    read -p "Enter new file name: " newname
                    mv "$oldname" "$newname"
                    echo "File renamed successfully."
                else
                    echo "File does not exist."
                fi
                ;;

    6)
            read -p "Enter file name or pattern to search: " pattern

            result=$(find . -name "$pattern")

            if [ -z "$result" ]; then
                echo "File not found."
            else
                echo "File(s) found:"
                echo "$result"
            fi
            ;;

    7)
                file_count=$(find . -type f | wc -l)
                dir_count=$(find . -type d | wc -l)

                echo "Number of files      : $file_count"
                echo "Number of directories: $dir_count"
                ;;

    8)
                echo "Exiting File Manager..."
                break
                ;;

    *)
                echo "Invalid choice. Please select between 1-8."
                ;;
    esac
done          