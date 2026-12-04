# Bash Tour

I am currently learning Bash Scripting, so here are some very simple Scripts!
___

## File Creator Script

### Description
This Bash script creates new empty files with the filenames you pass to it. It loops over all arguments and checks for each one whether a file with the same name already exists.

### Features
- Takes one or more filenames as command-line arguments.
- Shows a usage message and exits with an error (exit 1) if no filename is given.
- Checks if each filename already exists and prints an error if it does.
- Creates the files that do not exist yet.
- Goes on with the next file if there is an error, and exits with status 1 at the end.

### Known Issues
- Filenames starting with `-` are not supported.

### Usage

1. Make the script executable:

   ```bash
   chmod +x cr_file.sh
   ```

2. Run the script with one or more filenames:

   ```bash
   ./cr_file.sh notes.txt
   ./cr_file.sh notes.txt todo.txt "my file.txt"
   ```

### Requirements
- Linux or macOS
- Bash
___

## Git Push, Commit, Add All

### Description

This Bash script automates the basic Git workflow. It stages all changes, creates a commit with a user-defined commit message and pushes the changes to the remote repository.

Before executing the Git commands, the script asks the user for confirmation. On the `main` branch it shows an extra warning first.

### Features

- Takes a commit message as a command-line argument.
- Checks whether a commit message was provided, before asking anything.
- Shows the current branch and asks for confirmation. On `main` it shows a warning first.
- Stops if there is nothing to commit.
- Shows the changed files (`git status --short`) so you can check them.
- Asks for a final confirmation before executing Git commands.
- Uses `git add .` to stage all changes.
- Uses `git commit` to create a commit with the provided message.
- Uses `git push` to push changes to the remote repository.
- Uses `&&` to execute commands only if the previous command was successful.
- Cancels the operation if the user does not confirm.
- Returns an error status (exit 1) if no commit message is provided.

### Known Issues

- The script does not check whether you are inside a Git repository. Outside a repository, Git prints an error, and the script then prints "Nothing to commit" and exits with 0.

### Usage

1. Make the script executable:
```bash
chmod +x push_all.sh
```
2. Run the script with a commit message:
```bash
./push_all.sh "Added new features"
```
3. The script shows the current branch and asks for confirmation. Enter `y` to continue. On `main` you get a warning first.

4. Check the list of changed files, then confirm again with `y` or `Y`.

5. The script does the following:

- Stage all changes.

- Create a commit.

- Push the commit to the remote repository.

If you enter anything other than `y` or `Y` at the final confirmation, the operation is cancelled.

### Requirements

- Linux or macOS
- Bash
- Git
- An initialized Git repository
- A configured remote repository
