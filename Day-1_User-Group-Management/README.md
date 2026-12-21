# Day 1 – Linux User and Group Management

## 1. Objective

To perform and automate Linux user and group administration using Bash shell scripting. This practical demonstrates department group creation, bulk user account creation, password configuration, password ageing policies, and account verification.

## 2. Environment and Tools

| Component | Details |
|---|---|
| Operating System | Ubuntu Linux |
| Shell | Bash |
| Scripting Language | Bash Shell Scripting |
| Password Generation | OpenSSL |
| User Management | `useradd`, `usermod`, `userdel` |
| Group Management | `groupadd`, `groupdel` |
| Password Management | `passwd`, `chpasswd` |
| Password Ageing | `chage` |
| Account Verification | `id`, `getent` |

## 3. Practical Implementation

### Task 1: Environment Verification

Verified the Ubuntu Linux environment and checked the availability of the required user and group management commands.

### Task 2: Account File Backup

Created a protected backup directory and backed up the following Linux account configuration files:

- `/etc/passwd` – Stores user account information.
- `/etc/group` – Stores group information.
- `/etc/shadow` – Stores encrypted password information and password ageing details.
- `/etc/gshadow` – Stores secure group information.

### Task 3: Department Group Creation

Created 10 department groups to organize users based on their departments.

| S.No. | Department Group |
|---|---|
| 1 | developers |
| 2 | testers |
| 3 | devops |
| 4 | support |
| 5 | hr |
| 6 | finance |
| 7 | sales |
| 8 | marketing |
| 9 | designers |
| 10 | analysts |

### Task 4: Bulk User Account Creation

Created 10 user accounts for each department, resulting in 100 user accounts.

Each account was configured with:

- Unique User ID (UID).
- Appropriate primary group.
- Dedicated home directory.
- Bash login shell.

### Task 5: User Management Automation

Developed `user_management.sh` to automate user and group administration.

The script performs the following operations:

- Checks whether department groups already exist.
- Creates missing groups.
- Checks whether user accounts already exist.
- Validates existing account configurations.
- Creates missing user accounts.
- Reports successful operations and failures.

### Task 6: Password Management

Developed `password_management.sh` to automate initial password configuration.

The script performs:

- Random password generation using OpenSSL.
- Password assignment using `chpasswd`.
- Configuration of mandatory password changes at first login.
- Secure storage of initial credentials in a root-only file.
- Prevention of unnecessary password resets during repeated execution.

### Task 7: Password Ageing Configuration

Configured password ageing policies using the `chage` command.

| Password Policy | Configuration |
|---|---|
| Minimum password age | 1 day |
| Maximum password age | 90 days |
| Password expiry warning | 7 days |
| First-login password change | Enabled |

### Task 8: Account Verification

Verified all 100 user accounts using Linux account management utilities.

The following parameters were checked:

- User account existence.
- UID uniqueness.
- Correct primary group assignment.
- Home directory availability.
- Bash login shell configuration.
- Password configuration.
- Password ageing policies.

### Task 9: Idempotency Testing

Executed the user management script again to test its idempotency.

The script correctly identified all 100 existing accounts and skipped duplicate creation.

This confirmed that repeated execution does not create duplicate user accounts.

## 4. Final Verification Results

The following table summarizes the practical verification results.

| Verification Parameter | Expected | Verified |
|---|---:|---:|
| Department Groups | 10 | 10 |
| User Accounts | 100 | 100 |
| Unique UIDs | 100 | 100 |
| Correct Primary Groups | 100 | 100 |
| Valid Home Directories | 100 | 100 |
| Bash Login Shells | 100 | 100 |
| Passwords Configured | 100 | 100 |
| Password Ageing | 100 | 100 |
| Idempotency Test | PASS | PASS |

**Overall Result: Successfully Completed**

## 5. Project Directory Structure

The Day 1 practical files are organized as follows:

```text
Day-1_User-Group-Management/
│
├── README.md
├── commands.txt
├── user_management.sh
├── password_management.sh
│
└── output/
    └── screenshots/
        ├── 01_environment.png
        ├── 02_groups.png
        ├── 03_users.png
        └── ...
```

### File Descriptions

| File / Directory | Description |
|---|---|
| `README.md` | Documentation of the practical implementation |
| `commands.txt` | Linux commands executed during the practical |
| `user_management.sh` | Automates department group and user account creation |
| `password_management.sh` | Automates password generation and configuration |
| `output/` | Stores practical execution outputs |
| `screenshots/` | Stores screenshots as evidence of practical execution |

## 6. Security Considerations

The following security practices were implemented:

- Created protected backups of Linux account configuration files.
- Stored initial credentials outside the GitHub repository.
- Restricted credential file permissions to `600` (root access only).
- Restricted the credential directory permissions to `700`.
- Avoided displaying passwords during script execution.
- Kept sensitive credential information out of the public repository.

## 7. Learning Outcomes

Through this practical, I gained experience in:

1. Linux user and group administration.
2. Creating and managing multiple user accounts.
3. Bash scripting and administrative automation.
4. Password generation and configuration.
5. Password ageing and account security policies.
6. Linux file permissions and credential protection.
7. Account verification using Linux system utilities.
8. Idempotent scripting for reliable automation.

## 8. Conclusion

Successfully completed the Linux User and Group Management practical by creating 10 department groups and 100 user accounts using Bash automation.

Implemented password management, password ageing policies, account verification, and idempotency testing.

This practical provided hands-on experience in Linux system administration, shell scripting, user account management, and basic security practices.
