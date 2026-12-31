# Bash Tour

I am currently learning Bash scripting, so here are some simple scripts!

| Script | What it does |
|---|---|
| `cr_file.sh` | Creates new empty files |
| `push_all.sh` | Stages, commits and pushes all changes |
| `ssh_menu/ssh_menu.sh` | Connects to a server via an SSH menu |

___

## File Creator Script

### Description
Creates new empty files with the filenames you pass to it. It checks for each one whether a file with the same name already exists.

### Features
- Takes one or more filenames as command-line arguments.
- Shows a usage message and exits with status 1 if no filename is given.
- Prints an error for files that already exist and does not overwrite them.
- Goes on with the next file after an error and exits with status 1 at the end.

### Known Issues
- Filenames starting with `-` are not supported.

### Usage
```bash
chmod +x cr_file.sh
./cr_file.sh notes.txt todo.txt "my file.txt"
```

### Requirements
- Linux or macOS
- Bash

___

## Git Push All

### Description
Automates the basic Git workflow: stage all changes, commit with your message and push. It asks for confirmation first.

### Features
- Takes a commit message as argument and exits with status 1 if it is missing.
- Shows the current branch and asks for confirmation, with an extra warning on `main`.
- Stops if there is nothing to commit.
- Shows the changed files (`git status --short`) and asks for a final confirmation.
- Runs `git add .`, `git commit` and `git push`, each only if the previous step succeeded.
- Cancels if you do not confirm.

### Known Issues
- There is no check whether you are inside a Git repository. Outside one, Git prints an error, then the script prints "Nothing to commit" and exits with status 0.
- `git add .` stages everything in the current folder that is not listed in `.gitignore`.

### Usage
```bash
chmod +x push_all.sh
./push_all.sh "Added new features"
```
Enter `y` at the first question. The final question accepts `y` or `Y`.

### Requirements
- Linux or macOS
- Bash, Git
- A Git repository with a configured remote

___

## SSH Menu

### Description
Shows my servers in a menu and connects to the selected one via SSH.

### Features
- Reads the server list from a `.env` file, which is not committed.
- Checks with `ping` if the host is reachable before connecting.
- Prints an error on invalid input or an unreachable host.

### Known Issues
- Servers that block ping are reported as not reachable.

### Usage
```bash
cd ssh_menu
cp .env.example .env    # then add your servers
chmod +x ssh_menu.sh
./ssh_menu.sh
```
Format in `.env`, one server per line, ending with a newline:
```
1=user@192.0.2.10,server_name
```

### Requirements
- Linux or macOS
- Bash, ssh, ping
