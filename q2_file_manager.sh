#!/bin/bash

# Script Name: q2_file_manager.sh
# Description: File and directory manager using menu-driven interface
# Author: Your Name
# Date: 22 Feb 2026
while true
do
 echo "File Manager"
    echo "1. Create File"
    echo "2. Delete File"
    echo "3. Create Directory"
    echo "4. Delete Directory"
    echo "5. List Files"
    echo "6. Exit"
    echo "Enter your choice:"
    
    read choice

    case $choice in
        1)
            echo "Enter file name to create "
            read filename
            touch "$filename"
            echo "File created successfully."
            ;;

        2)
            echo "Enter file name to delete"
            read filename
            rm -i "$filename"
            ;;

        3)
            echo "Enter directory name to create"
            read dirname
            mkdir "$dirname"
            echo "Directory created successfully."
            ;;

        4)
            echo "Enter directory name to delete"
            read dirname
            rmdir "$dirname"
            ;;

        5)
            echo "Files and directories"
            ls
            ;;

        6)
            echo "Exiting program"
            break
            ;;

        *)
            echo "Invalid choice, try again"
            ;;
    esac

    echo ""
done