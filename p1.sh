
# p1.sh - Contact Management System
# Works with file in this format:
# id: <id>
# name: <name>
# birth date: <birth_date>
# address: <address>

get_contact_by_id() {
    local id="$1"
    local file="$2"
    local result
    result=$(grep -A3 "^id: $id" "$file")

    if [ -n "$result" ]; then
        echo "Contact found:"
        echo "$result"
    else
        echo "No contact found with id: $id"
        echo "Displaying all contacts:"
        cat "$file"
    fi
}


del_contact_by_id() {
    local id="$1"
    local file="$2"

    if grep "^id: $id" "$file"; then
        sed -i "/^id: $id/,+3d" "$file"
        echo "Contact with id: $id deleted successfully"
    else
        echo "No contact found with id: $id"
    fi
}

# del_contact_by_id "$@"

create_contact(){
    local id="$1"
    local name="$2"
    local birth_date="$3"
    local address="$4"
    local file="$5"

    if grep -q "^id: $id" "$file"; then
        echo "Contact with id: $id already exists."
        exit 1
    fi

    # Use printf to handle newlines correctly
    printf "id: %s\nname: %s\nbirth date: %s\naddress: %s\n" \
        "$id" "$name" "$birth_date" "$address" >> "$file"

    echo "Contact created successfully"
    echo  "id: $id"
    echo "name: $name"
    echo "birth date: $birth_date"
    echo "address: $address"
    echo "Contact saved to $file"
}

# create_contact "$@"

update_name_by_id(){
    local id="$1"
    local new_name="$2"
    local file="$3"
    local old_version=$(get_contact_by_id "$id" "$file")

    if grep -q "^id: $id" "$file"; then
        sed -i "/^id: $id/,+3 s/^name: .*/name: $new_name/" "$file"
        echo "Name updated successfully"
        echo "----- Old version -----"
        echo "$old_version"
        echo "----- Updated version -----"
        get_contact_by_id "$id" "$file"

    else
        echo "No contact found with id: $id"
    fi
}

# update_name_by_id "$@"
echo "Welcome to the Contact Management System"
keep_running="yes"

while [ "$keep_running" != "no" ]; do
    echo "Please insert a number to choose an option:"
    echo "1 -- Get contact by Id or get all contacts if Id is not found"
    echo "2 -- Create contact"
    echo "3 -- Update contact's name by Id"
    echo "4 -- Delete contact by Id"
    echo "5 -- Exit"
    read -p "Please enter your choice (1-5): " option

    case $option in
    1)
        read -p"Enter contact Id: " id
        read -p "Enter file name: " file_name

        # Check if any of the variables are empty
        if [ -z "$id" ] || [ -z "$file_name" ]; then
            echo "Id or file name cannot be empty."
            exit 1
        fi

        # Check if the file exists
        if [ ! -f "$file_name" ]; then
            echo "File $file_name does not exist."
            exit 1
        fi

        # Get contact by Id
        get_contact_by_id "$id" "$file_name"
        ;;
    2)
        echo "Enter contact details:"
        read -p "Enter contact Id:" id
        read -p "Enter contact name: " name
        read -p "Enter contact birth date: " birth_date
        read -p "Enter contact address: " address
        read -p "Enter file name to save contact: " file_name

        # Check if any of the variables are empty
        if [ -z "$id" ] || [ -z "$name" ] || [ -z "$birth_date" ] || [ -z "$address" ] || [ -z "$file_name" ]; then
            echo "Id, name, birth date, address, or file name cannot be empty."
            exit 1
        fi 

        # Check if the file exists
        if [ ! -f "$file_name" ]; then
            echo "File $file_name does not exist."
            exit 1
        fi

        # Create a new contact
        create_contact "$id" "$name" "$birth_date" "$address" "$file_name"
        ;;
    3)
        echo "Enter contact Id to update name:"
        read -p "Enter contact Id: " id
        read -p "Enter new name: " new_name
        read -p "Enter file name: " file_name

        # Check if any of the variables are empty
        if [ -z "$id" ] || [ -z "$new_name" ] || [ -z "$file_name" ]; then
            echo "Id, new name, or file name cannot be empty."
            exit 1
        fi

        # Check if the file exists
        if [ ! -f "$file_name" ]; then
            echo "File $file_name does not exist."
            exit 1
        fi

        # Update the contact's name by Id
        update_name_by_id "$id" "$new_name" "$file_name"
        ;;
    4)
        read -p "Enter contact Id: " id
        read -p "Enter file name: " file_name

        # Check if any of the variables are empty
        if [ -z "$id" ] || [ -z "$file_name" ]; then
            echo "Id or file name cannot be empty."
            exit 1
        fi

        # Check if the file exists
        if [ ! -f "$file_name" ]; then
            echo "File $file_name does not exist."
            exit 1
        fi

        # Delete the contact by Id
        del_contact_by_id "$id" "$file_name"
        ;;
    5)
        echo "Exiting the Contact Management System. Goodbye!"
        exit 0
        ;;
    *)
        echo "Invalid option. Please try again."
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

echo "Exiting the Contact Management System. Goodbye!"
exit 0
# End of p1.sh
