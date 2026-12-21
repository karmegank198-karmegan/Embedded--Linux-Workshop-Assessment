#!/bin/bash

set -u

# Run this script as root
if [[ $EUID -ne 0 ]]; then
    echo "Please run this script using sudo."
    exit 1
fi

# Protected credential storage
CREDENTIAL_DIR="/root/day1_account_backup"
CREDENTIAL_FILE="$CREDENTIAL_DIR/initial_credentials.csv"

install -d -m 700 "$CREDENTIAL_DIR"

# Create the credential file if it does not exist
if [[ ! -e "$CREDENTIAL_FILE" ]]; then
    touch "$CREDENTIAL_FILE"
    chmod 600 "$CREDENTIAL_FILE"
fi

# Department and username prefixes
declare -A departments=(
    [developers]="dev"
    [testers]="test"
    [devops]="ops"
    [support]="sup"
    [hr]="hr"
    [finance]="fin"
    [sales]="sales"
    [marketing]="mkt"
    [designers]="des"
    [analysts]="ana"
)

echo "Starting password generation..."

for group in "${!departments[@]}"; do

    prefix="${departments[$group]}"

    for i in $(seq 1 10); do

        username=$(printf "%s%02d" "$prefix" "$i")

        # Check whether the user exists
        if ! id "$username" &>/dev/null; then
            echo "User $username does not exist. Skipping."
            continue
        fi

        # Check existing password status
        status=$(passwd -S "$username" | awk '{print $2}')

        # Do not reset an existing password
        if [[ "$status" == "P" ]]; then
            echo "Password already configured for $username. Skipping."
            continue
        fi

        # Generate a unique random password
        password=$(openssl rand -hex 16)

        # Assign password without displaying it
        if printf '%s:%s\n' "$username" "$password" | chpasswd; then

            # Force password change at first login
            chage -d 0 "$username"

            # Store credentials securely
            printf '%s,%s\n' "$username" "$password" >> "$CREDENTIAL_FILE"

            echo "Password configured for $username"

        else
            echo "Password configuration failed for $username"
        fi

        unset password

    done
done

chmod 600 "$CREDENTIAL_FILE"

echo "Password configuration completed."
echo "Credentials stored in a root-only protected file."

