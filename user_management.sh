
#!/bin/bash

if [ "$EUID" -ne 0 ]; then
    echo "Please run using sudo."
    exit 1
fi

while true; do

    echo "============================="
    echo " LINUX USER MANAGEMENT SYSTEM"
    echo "============================="
    echo "1. Create User"
    echo "2. Create Group"
    echo "3. Assign User to Group"
    echo "4. Lock User Password"
    echo "5. Unlock User Password"
    echo "6. Display User Information"
    echo "7. Change File Permissions"
    echo "8. List Regular Users"
    echo "9. Exit"

    read -r -p "Enter choice: " choice

    case "$choice" in
        1)
            read -r -p "Username: " username

            if [[ "$username" =~ ^lab_[a-z0-9_]+$ ]]; then
                useradd -m -s /bin/bash "$username" &&
                passwd "$username"
            else
                echo "Use a username starting with lab_"
            fi
            ;;
        2)
            read -r -p "Group name: " groupname

            if [[ "$groupname" =~ ^lab_[a-z0-9_]+$ ]]; then
                groupadd "$groupname"
            else
                echo "Use a group starting with lab_"
            fi
            ;;
        3)
            read -r -p "Username: " username
            read -r -p "Group: " groupname

            if [[ "$username" =~ ^lab_[a-z0-9_]+$ ]] &&
               [[ "$groupname" =~ ^lab_[a-z0-9_]+$ ]]; then
                usermod -aG "$groupname" "$username"
            else
                echo "Only lab users and groups allowed."
            fi
            ;;
        4|5)
            read -r -p "Username: " username

            if [[ "$username" =~ ^lab_[a-z0-9_]+$ ]]; then
                if [ "$choice" = 4 ]; then
                    passwd -l "$username"
                else
                    passwd -u "$username"
                fi
            else
                echo "Only lab users allowed."
            fi
            ;;
        6)
            read -r -p "Username: " username
            id -- "$username"
            ;;
        7)
            read -r -p "Lab file path: " filepath
            read -r -p "Permission (e.g. 640): " mode

            if [[ "$mode" =~ ^[0-7]{3}$ ]]; then
                chmod "$mode" -- "$filepath"
                ls -l -- "$filepath"
            else
                echo "Invalid permission."
            fi
            ;;
        8)
            getent passwd | awk -F: \
                '$3 >= 1000 && $3 < 65534 {
                    print $1, $3, $6
                }'
            ;;
        9)
            echo "Exiting..."
            break
            ;;
        *)
            echo "Invalid choice."
            ;;
    esac
done
