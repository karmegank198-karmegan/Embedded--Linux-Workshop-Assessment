#!/bin/bash

set -u
set -o pipefail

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

created=0
skipped=0
failed=0

echo "Starting Linux User Creation..."

# Authenticate before starting
if ! sudo -v; then
    echo "ERROR: Sudo authentication failed."
    exit 1
fi

for group in "${!departments[@]}"
do
    prefix="${departments[$group]}"

    # Check whether the department group exists
    if ! getent group "$group" >/dev/null; then
        echo "ERROR: Group $group does not exist."
        ((failed += 10))
        continue
    fi

    for i in $(seq 1 10)
    do
        username=$(printf "%s%02d" "$prefix" "$i")

        if id "$username" &>/dev/null; then

            # Check existing account configuration
            actual_group=$(id -gn "$username")
            user_info=$(getent passwd "$username")

            home_dir=$(echo "$user_info" | cut -d: -f6)
            shell=$(echo "$user_info" | cut -d: -f7)

            if [[ "$actual_group" == "$group" &&
                  -d "$home_dir" &&
                  "$shell" == "/bin/bash" ]]; then

                echo "VALID: $username already exists. Skipping."
                ((skipped += 1))
            else
                echo "ERROR: $username exists but its configuration is incorrect."
                ((failed += 1))
            fi

        else

            if sudo useradd -m -s /bin/bash -g "$group" "$username"; then
                echo "CREATED: $username"
                ((created += 1))
            else
                echo "ERROR: Failed to create $username"
                ((failed += 1))
            fi

        fi
    done
done

echo
echo "========== USER CREATION SUMMARY =========="
echo "Users created : $created"
echo "Users skipped : $skipped"
echo "Failures      : $failed"
echo "Total checked : $((created + skipped + failed))"
echo "============================================"

if (( failed > 0 )); then
    exit 1
fi

exit 0
