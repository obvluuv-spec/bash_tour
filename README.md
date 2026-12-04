# Bash Tour

I am currently learning Bash Scripting, so here are some very simple Scripts!
___

## File Creator Script

### Description
This Bash script creates a new empty file with the filename you pass to it. Before creating the file, it checks whether a file with the same name already exists.

### Features
- Takes the filename as a command-line argument.
- Shows a usage message and exits with an error (exit 1) if no filename is given.
- Checks if the filename already exists.
- Creates the file if it does not exist.
- Never overwrites an existing file: it prints an error and exits instead.

### Usage

1. Make the script executable:

   ```bash
   chmod +x cr_file.sh
   ```

2. Run the script with the filename:

   ```bash
   ./cr_file.sh notes.txt
   ```

### Requirements
- Linux or macOS
- Bash
___

## Git Push, Commit, Add All


### Description

This Bash script automates the basic Git workflow. It stages all changes, creates a commit with a user-defined commit message and pushes the changes to the remote repository.

Before executing the Git commands, the script asks the user for confirmation.

### Features

- Takes a commit message as a command-line argument.
- Checks whether a commit message was provided, before asking anything.
- Stops if there is nothing to commit.
- Shows the changed files (`git status --short`) so you can check them.
- Asks for confirmation before executing Git commands.
- Uses git add . to stage all changes.
- Uses git commit to create a commit with the provided message.
- Uses git push to push changes to the remote repository.
- Uses && to execute commands only if the previous command was successful.
- Cancels the operation if the user does not confirm.
- Returns an error status (exit 1) if no commit message is provided.

### Usage

1. Make the script executable:
```bash
chmod +x push_all.sh
```
2. Run the script with a commit message:
```bash
./push_all.sh "Added new features"
```
3. Check the list of changed files, then confirm by entering y or Y.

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
