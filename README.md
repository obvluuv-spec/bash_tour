# Bash Tour

I am currently learning Bash Scripting, so here are some very simple Scripts!
___

## File Creator Script

## Description
This Bash script creates a new file with a user-defined filename. Before creating the file, it checks whether a file with the same name already exists.

## Features
- Prompts the user for a filename.
- Checks if the filename already exists.
- Creates the file if it does not exist.
- Prevents accidentally overwriting existing files.

## Usage

1. Make the script executable:

   ```bash
   chmod +x cr_file.sh
   ```

2. Run the script:

   ```bash
   ./cr_file.sh # add here the filename
   ```

3. Enter the desired filename when prompted.

## Requirements
- Linux or macOS
- Bash
___

## Git Push, Commit, Add All


### Description

This Bash script automates the basic Git workflow. It stages all changes, creates a commit with a user-defined commit message and pushes the changes to the remote repository.

Before executing the Git commands, the script asks the user for confirmation.

### Features

-Takes a commit message as a command-line argument.
- Checks whether a commit message was provided.
- Asks for confirmation before executing Git commands.
- Uses git add . to stage all changes.
- Uses git commit to create a commit with the provided message.
- Uses git push to push changes to the remote repository.
- Uses && to execute commands only if the previous command was successful.
- Cancels the operation if the user does not confirm.
- Returns an error status (exit 1) if no commit message is provided.

### Usage

1. Make the script executable:
```
chmod +x git_push.sh
```
2. Run the script with a commit message:
```
./git_push.sh "Added new features"
```
3. Confirm the operation by entering y or Y.

4. The script will:

- Stage all changes.

- Create a commit.

- Push the commit to the remote repository.

If you enter anything other than y or Y, the operation will be cancelled.

### Requirements

- Linux or macOS
- Bash
- Git
- An initialized Git repository
- A configured remote repository
