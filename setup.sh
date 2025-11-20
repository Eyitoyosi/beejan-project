#!/bin/bash

# 1. Configuration and Logging Setup 

# Define log file
LOG_FILE="setup.log"

# Define color codes for user-friendly output using ANSII Escape Codes
# \e[1;32m means: \e[ - start color; 1 - bold text; 32m - green color
NC='\e[0m'       # No Color - resets text color
INFO_C='\e[1;34m'   # Blue for INFO
SUCCESS_C='\e[1;32m' # Green for SUCCESS
WARNING_C='\e[1;33m' # Yellow for WARNING
ERROR_C='\e[1;31m'   # Red for ERROR

# List of essential packages to install (Python-specific)
PYTHON_PACKAGES="pandas requests numpy"

# Function to write messages to both the terminal and the log file
log_message() {
    local level=$1
    local message=$2
    local color=$3

    # Log to file with timestamp and log level
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] [$level] $message" >> $LOG_FILE

    # Print to terminal with color
    echo -e "${color}[$level] $message${NC}"
}

# 2. Error Handling 

# Set up the script to stop immediately if any command fails
# 'set -e' will exit the script right away if any command returns a non-zero exit status.
# -u  will exit if undefined variables cause error
# -o pipefail - fail if any command in a pipeline fails
set -euo pipefail

# Trap function: called when the script exits due to an error (set -e)
# $? holds the exit status of the last executed command
trap '
    if [ $? -ne 0 ]; then
        log_message ERROR "A critical error occurred. Setup halted." "$ERROR_C"
    fi
' EXIT

# Clear old log file before starting
> $LOG_FILE

# 3. Core Functions 

# Function to check, create, and activate the virtual environment
setup_venv() {
    log_message INFO "Starting virtual environment setup..." "$INFO_C"

    # Check if the .venv directory already exists
    if [ -d ".venv" ]; then
        log_message WARNING "Virtual environment (.venv) already exists." "$WARNING_C"
    else
        log_message INFO "Creating new virtual environment in .venv..." "$INFO_C"
        # Create the virtual environment
        python3 -m venv .venv
        log_message SUCCESS "Virtual environment created successfully." "$SUCCESS_C"
    fi

    # Activate the virtual environment
    # Note: 'source' command is used for activation in a script.
    # The activation *only* lasts for the duration of the script's execution.
    # The user must activate it manually in their shell after the script finishes.
    source .venv/bin/activate
    log_message SUCCESS "Virtual environment activated for script execution." "$SUCCESS_C"
}

# Function to upgrade pip
upgrade_pip() {
    log_message INFO "Upgrading pip to the latest version..." "$INFO_C"
    # The '-m pip' ensures we are using the pip associated with the active environment
    pip install --upgrade pip
    log_message SUCCESS "Pip upgraded successfully." "$SUCCESS_C"
}

# Function to install essential Python packages
install_packages() {
    log_message INFO "Installing essential Python packages: $PYTHON_PACKAGES" "$INFO_C"
    # -q is for quiet, less verbose output
    pip install -q $PYTHON_PACKAGES
    log_message SUCCESS "Packages installed successfully." "$SUCCESS_C"
}

# Function to generate the .gitignore file
generate_gitignore() {
    log_message INFO "Checking for .gitignore file..." "$INFO_C"

    # Check if the file already exists
    if [ -f ".gitignore" ]; then
        log_message WARNING ".gitignore file already exists. Skipping creation." "$WARNING_C"
    else
        log_message INFO "Creating new .gitignore file..." "$INFO_C"
        
        # Use 'cat << EOF > .gitignore' for multi-line file creation
        cat << EOF > .gitignore
# Python
__pycache__/
*.pyc
.mypy_cache/
.pytest_cache/

# Virtual Environment
.venv/
venv/
env/

# Data and Logs
*.csv
*.xls
*.log
!setup.log
EOF
        log_message SUCCESS ".gitignore file created with standard Python rules." "$SUCCESS_C"
    fi
}

# 4. Main Execution Flow 

main() {
    log_message INFO "Beejan Technology Project Environment Bootstrapper Starting..." "$INFO_C"
    log_message INFO "Output will be logged to $LOG_FILE" "$INFO_C"

    setup_venv
    upgrade_pip
    install_packages
    generate_gitignore

    log_message SUCCESS "Project setup is COMPLETE!" "$SUCCESS_C"
    echo -e "\n${INFO_C}NOTE: The virtual environment was activated for the script.${NC}"
    echo -e "${INFO_C}Please run 'source .venv/bin/activate' manually in your terminal to continue working.${NC}\n"
}


main
