#!/bin/bash

set -e

# Variables
USERS=("alice" "bob")
GROUP="devteam"
SHARED_DIR="/dev/shared"

echo "Creating group if it doesn't exist..."

if ! getent group "$GROUP" > /dev/null; then
    sudo groupadd "$GROUP"
    echo "Group $GROUP created."
else
    echo "Group $GROUP already exists."
fi

echo "Creating users and adding to group..."

for user in "${USERS[@]}"; do
    if ! id "$user" &>/dev/null; then
        sudo useradd -m "$user"
        echo "User $user created."
    else
        echo "User $user already exists."
    fi

    sudo usermod -aG "$GROUP" "$user"
    echo "User $user added to $GROUP."
done

echo "Creating shared directory..."

if [ ! -d "$SHARED_DIR" ]; then
    sudo mkdir -p "$SHARED_DIR"
    echo "Directory $SHARED_DIR created."
else
    echo "Directory already exists."
fi

echo "Setting ownership and permissions..."

sudo chown :"$GROUP" "$SHARED_DIR"
sudo chmod 770 "$SHARED_DIR"
sudo chmod g+s "$SHARED_DIR"

echo "Setup completed successfully!"
