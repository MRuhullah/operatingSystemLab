
while true
do
    echo "===== MENU ====="
    echo "1. Check a file"
    echo "2. List files"
    echo "3. Display current directory"
    echo "4. Create a file"
    echo "5. Delete a file"
    echo "6. Rename a file"
    echo "7. Exit"

    echo "Enter your choice:"
    read choice

    case "$choice" in
        1)
            echo "Enter filename:"
            read file
            if [ -e "$file" ]
              then
                echo "File or directory exists."
            else
                echo "File or directory does not exist."
            fi
            ;;

        2)
            ls -l
            ;;

        3)
            pwd
            ;;

        4)
            echo "Enter filename to create:"
            read file
            if [ -e "$file" ]
              then
                echo "File already exists."
            else
                touch "$file"
                echo "File created successfully."
            fi
            ;;

        5)
            echo "Enter filename to delete:"
            read file
            if [ -f "$file" ]
              then
                rm -i -- "$file"
            else
                echo "File does not exist."
            fi
            ;;

        6)
            echo "Enter current filename:"
            read old
            if [ -f "$old" ]
              then
                echo "Enter new filename:"
                read new
                if [ -e "$new" ]
                  then
                    echo "New filename already exists."
                else
                    mv -- "$old" "$new"
                    echo "File renamed successfully."
                fi
            else
                echo "File does not exist."
            fi
            ;;

        7)
            echo "Exiting program..."
            break
            ;;

        *)
            echo "Invalid choice."
            ;;
    esac
done

exit 0

