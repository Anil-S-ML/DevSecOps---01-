#!/bin/bash

# Check if at least one argument is provided
if [ "$#" -eq 0 ]; then
    echo "Please provide at least one username"
    exit 1
fi

# Loop through all arguments
for USERNAME in "$@"
do
    if id "$USERNAME" &>/dev/null; then
        echo "User $USERNAME already exists"
    else
        echo "Creating user $USERNAME..."

        sudo useradd -m -s /bin/bash "$USERNAME"
        sudo usermod -aG sudo "$USERNAME"

        SPEC=$(echo '!@#$%^&*()_+=' | fold -w1 | shuf | head -n1)
        PASSWORD="India@${RANDOM}${SPEC}"

        echo "${USERNAME}:${PASSWORD}" | sudo chpasswd

        echo "User $USERNAME created successfully"
        echo "Password: $PASSWORD"
        echo "----------------------------"
    fi
done
