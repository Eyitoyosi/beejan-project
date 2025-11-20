🐍 Python Project Environment Bootstrapper (setup.sh)

This Bash script automates the initial setup for new Python data engineering projects, ensuring a consistent, isolated, and ready-to-use development environment with a single command.

It provides clear, color-coded feedback for every step and logs all actions to a dedicated file (setup.log).

🚀 What the Script Does

The setup.sh script executes the following tasks in sequence:

Logging Setup: Clears the existing setup.log and configures color-coded output for INFO, SUCCESS, WARNING, and ERROR messages.

Strict Error Handling: Uses set -euo pipefail to ensure the script halts immediately and gracefully upon any error (e.g., Python not found, package installation failure).

Virtual Environment (.venv) Management:

Checks if the .venv directory already exists.

If missing, it creates a new virtual environment using python3 -m venv .venv.

It then activates the environment for the duration of the script's execution.

Dependency Management:

Upgrades pip to the latest version within the active virtual environment.

Installs essential Data Science/Engineering packages (pandas, requests, numpy).

Git Ignore Configuration:

Checks for an existing .gitignore file.

If missing, it generates a new one with standard exclusions for Python development (e.g., .venv/, __pycache__/, log files).

▶️ How to Execute the Script

Follow these steps to run the bootstrapper in your project directory:

Step 1: Save the Script

Ensure the script content is saved in a file named setup.sh in the root directory of your project.

Step 2: Make it Executable

You must give the file permission to run as a program:

chmod +x setup.sh


Step 3: Run the Script

Execute the script using the ./ prefix:

./setup.sh


Step 4: Activate the Environment (Manually)

The script activates the environment only for its own operations. To start working, you must activate it manually once the script completes:

source .venv/bin/activate


To exit the environment when finished:

deactivate


## 🖥️ Example Outputs

The script's primary feature is its colored output. This is an example of what you will see when running the script for the first time:

[INSERT EXAMPLE OUTPUT HERE]

# Example of a successful first run (replace this block with your actual output):

# [INFO] 🚀 Beejan Technology Project Environment Bootstrapper Starting...
# [INFO] Output will be logged to setup.log
# [INFO] Starting virtual environment setup...
# [INFO] Creating new virtual environment in .venv...
# [SUCCESS] Virtual environment created successfully.
# [SUCCESS] Virtual environment activated for script execution.
# [INFO] Upgrading pip to the latest version...
# # (Pip output will show here)
# [SUCCESS] Pip upgraded successfully.
# [INFO] Installing essential Python packages: pandas requests numpy
# [SUCCESS] Packages installed successfully.
# [INFO] Checking for .gitignore file...
# [INFO] Creating new .gitignore file...
# [SUCCESS] .gitignore file created with standard Python rules.
# [SUCCESS] ✨ Project setup is COMPLETE!

# NOTE: The virtual environment was activated for the script.
# Please run 'source .venv/bin/activate' manually in your terminal to continue working.


🧠 Challenges Faced and Lessons Learned

Developing this script highlighted several critical principles for robust automation:

1. Robust Error Handling (set -euo pipefail)

Initially, using only set -e was insufficient. The biggest challenge was ensuring the script failed loudly and cleanly if any required command failed (e.g., a package installation failing inside a pipeline).

Lesson Learned: Adopting the "strict mode" (set -euo pipefail) is essential. It guarantees that the script terminates if an unassigned variable is used (-u) or if any command in a pipe fails (-o pipefail), preventing silent errors.

2. Virtual Environment Activation Scope

A key challenge was the temporary nature of the source command. Running source .venv/bin/activate inside the script only activates the environment for that script's process, not the user's terminal session.

Lesson Learned: The script must explicitly inform the user that manual activation (source .venv/bin/activate) is required after the script completes its execution.

3. Separation of Concerns (Functions)

Organizing the code into discrete functions (setup_venv, upgrade_pip, generate_gitignore) was crucial for readability and maintenance.

Lesson Learned: Functions like log_message provide a single, reusable utility for logging, making it easy to change the logging format or colors without modifying every status message call.
