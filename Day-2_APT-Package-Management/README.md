# Day 2 – APT Package Management

## Objective
To understand and perform package management operations in Ubuntu Linux using APT and DPKG commands.

## Environment
- Operating System: Ubuntu Linux
- Package Manager: APT
- Package Used: tree
- Architecture: amd64

## Practical Tasks

### Task 1 – Check Package Installation
Used `dpkg -s tree` to check whether the tree package was installed.

Result: The package was initially installed.

### Task 2 – Installation Confirmation
Used `sudo apt install tree` to check the package installation status.

Result: APT reported that tree was already the newest version.

### Task 3 – Display Package Information
Used `apt show tree` to view package details, including:
- Package name
- Version
- Architecture
- Maintainer
- Package size
- Installed size
- Dependencies
- Description

### Task 4 – Check Package Version and Repository
Used `apt policy tree` to identify:
- Installed version
- Candidate version
- Repository
- Package priority

Result:
- Installed version: 2.3.1-1
- Candidate version: 2.3.1-1
- Repository: Ubuntu resolute/universe
- Priority: 500

### Task 5 – List Package Files
Used `dpkg -L tree` to list files installed by the package.

Identified:
- Executable: `/usr/bin/tree`
- Documentation: `/usr/share/doc/tree`
- Manual page: `/usr/share/man/man1/tree.1.gz`

### Task 6 – Identify Package Ownership
Used `dpkg -S /usr/bin/tree` to identify the package that owns the executable.

Result: `tree` owns `/usr/bin/tree`.

Verified the executable using `ls -l /usr/bin/tree` and checked its version using `tree --version`.

### Task 7 – Package Removal and Verification
Checked the installed version, available upgrades, package files and executable ownership.

Removed the package using:

`sudo apt remove tree`

Verified removal using `dpkg -s tree` and checked that the executable no longer existed.

## Screenshots

The `output/screenshots/` directory contains seven screenshots documenting the practical tasks.

## Conclusion

Successfully performed package status checks, installation checks, package information retrieval, version and repository inspection, file listing, package ownership identification and package removal using APT and DPKG.
