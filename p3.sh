
# p3.sh - Book Management System
# Works with file in this format:
# <isbn>|<title>|<stocks>

get_book_by_isbn() {
    local isbn="$1"
    local file="$2"
    local result=$(grep "^$isbn|" "$file")

    if [ -n "$result" ]; then
        echo "Book found:"
        echo "$result"
    else
        echo "No book found with ISBN: $isbn"
        echo "Displaying all books:"
        cat "$file"
    fi
}

del_book_by_isbn() {
    local isbn="$1"
    local file="$2"

    if grep "^$isbn|" "$file"; then
        sed -i "/^$isbn|/d" "$file"
        echo "Book with ISBN: $isbn deleted successfully"
    else
        echo "No book found with ISBN: $isbn"
    fi
}

create_book() {
    local isbn="$1"
    local title="$2"
    local stocks="$3"
    local file="$4"

    if grep "^$isbn|" "$file"; then
        echo "Book with ISBN: $isbn already exists."
        exit 1
    fi

    printf "%s|%s|%s\n" "$isbn" "$title" "$stocks" >> "$file"

    echo "Book created successfully"
    printf "%s|%s|%s\n" "$isbn" "$title" "$stocks"
    echo "Book saved to $file"
}

update_title_by_isbn() {
    local isbn="$1"
    local new_title="$2"
    local file="$3"
    local old_version=$(get_book_by_isbn "$isbn" "$file")

    if [ -n "$old_version" ]; then
        sed -i -E "s/^($isbn\|)[^|]*/\1$new_title/" "$file"
        echo "Title updated successfully"
        echo "----- Old version -----"
        echo "$old_version"
        echo "----- Updated version -----"
        grep "^$isbn|" "$file"
    else
        echo "No book found with ISBN: $isbn"
    fi
}

del_stock_by_isbn() {
    local isbn="$1"
    local file="$2"
    local new_stock=0

    if grep "^$isbn|" "$file"; then
        sed -i -E "s/^($isbn\|[^|]*\|)[^|]+/\1$new_stock/" "$file"
        echo "Stock for book with ISBN: $isbn set to 0 successfully"
    else
        echo "No book found with ISBN: $isbn"
    fi
}

echo "Welcome to the Book Management System"
keep_running="yes"

while [ "$keep_running" != "no" ]; do
    echo "Please choose an option:"
    echo "1 -- Get book by ISBN"
    echo "2 -- Create a new book"
    echo "3 -- Set stock to 0 for a book by ISBN"
    echo "4 -- Update book title by ISBN"
    echo "5 -- Delete book by ISBN"
    echo "6 -- Exit"

    read -p "Enter your choice: " choice

    case $choice in
        1)
            read -p "Enter ISBN: " isbn
            read -p "Enter file name: " file_name

            if [ -z "$isbn" ] || [ -z "$file_name" ]; then
                echo "ISBN or file name cannot be empty."
                exit 1
            fi
        
            if [ ! -f "$file_name" ]; then
                echo "File $file_name does not exist."
                exit 1
            fi
            # Get book by ISBN
            get_book_by_isbn "$isbn" "$file_name"
            ;;
        2)
            read -p "Enter ISBN: " isbn
            read -p "Enter Title: " title
            read -p "Enter Stocks: " stocks
            read -p "Enter file name to save book: " file_name

            if [ -z "$isbn" ] || [ -z "$title" ] || [ -z "$stocks" ]; then
                echo "ISBN, title, or stocks cannot be empty."
                exit 1
            fi

            if [ ! -f "$file_name" ]; then
                echo "File $file_name does not exist."
                exit 1
            fi
            # Create a new book
            create_book "$isbn" "$title" "$stocks" "$file_name"
            ;;
        3)
            read -p "Enter ISBN: " isbn
            read -p "Enter File Name: " file_name

            if [ -z "$isbn" ] || [ -z "$file_name" ]; then
                echo "ISBN or file name cannot be empty."
                exit 1
            fi

            if [ ! -f "$file_name" ]; then
                echo "File $file_name does not exist."
                exit 1
            fi
            # Delete book by ISBN
            del_stock_by_isbn "$isbn" "$file_name"
            ;;

        4)
            read -p "Enter ISBN: " isbn
            read -p "Enter new Title: " new_title
            read -p "Enter file name: " file_name

            if [ -z "$isbn" ] || [ -z "$new_title" ]; then
                echo "ISBN or new title cannot be empty."
                exit 1
            fi

            if [ ! -f "$file_name" ]; then
                echo "File $file_name does not exist."
                exit 1
            fi
            # Update book title by ISBN
            update_title_by_isbn "$isbn" "$new_title" "$file_name"
            ;;
        5)
            read -p "Enter ISBN: " isbn
            read -p "Enter file name: " file_name

            if [ -z "$isbn" ] || [ -z "$file_name" ]; then
                echo "ISBN or file name cannot be empty."
                exit 1
            fi

            if [ ! -f "$file_name" ]; then
                echo "File $file_name does not exist."
                exit 1
            fi
            # Delete the book by ISBN
            del_book_by_isbn "$isbn" "$file_name"
            ;;
        6)
            echo "Exiting the Book Management System. Goodbye!"
            exit 0
            ;;
        *)
            echo "Invalid option, please try again."
            ;;
    esac

    # Ask if the user wants to continue
    read -p "Do you want to continue? (yes/no): " keep_running
    keep_running=${keep_running,,} # Convert to lowercase

    if [[ "$keep_running" != "yes" && "$keep_running" != "no" ]]; then
        echo "Invalid input. Exiting the system."
        exit 1
    fi

done

echo "Exiting the Book Management System. Goodbye!"
exit 0
# End of p3.sh