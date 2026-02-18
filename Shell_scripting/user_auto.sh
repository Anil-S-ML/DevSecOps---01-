#check if user already exist in the system 
#generate random password for the user
#add user to the system with the generated password
#expire the password after 30 days
#make sure user has sudo permissions 

#!/bin/bash
#!/bin/bash

USERNAME="$1"

# Check if exactly one argument is passed
if [ "$#" -ne 1 ]; then
    echo "You have given $# arguments. Please provide exactly one argument (username)."
    exit 1
fi

# Check if user already exists
if id "$USERNAME" &>/dev/null; then
    echo "User $USERNAME already exists in the system"
    exit 0
fi

echo "Creating user $USERNAME..."

# Create user with home directory and bash shell
sudo useradd -m -s /bin/bash "$USERNAME"

# Add user to sudo group
sudo usermod -aG sudo "$USERNAME"

# Generate random special character
SPEC=$(echo '!@#$%^&*()_+=' | fold -w1 | shuf | head -n1)

# Generate password
PASSWORD="India@${RANDOM}${SPEC}"

# Set password
echo "${USERNAME}:${PASSWORD}" | sudo chpasswd

echo "User $USERNAME created successfully!"
echo "Generated Password: $PASSWORD"
