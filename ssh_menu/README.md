# SSH Menu

A small Bash script that shows my servers in a menu and connects to the one I pick via SSH.

## Features

- Server list is read from a `.env` file
- Checks with `ping` if the host is reachable before connecting
- Rejects invalid input

## Setup

```bash
cp .env.example .env
chmod +x ssh_menu.sh
```

Add one server per line to `.env`, without spaces around `=` and `,`:

```
1=user@192.0.2.10,server_name
```

The file must end with a newline, otherwise the last entry is skipped.

## Usage

```bash
./ssh_menu.sh
```

## Requirements

`bash`, `ssh` and `ping` (Linux or macOS)

## Notes

- `.env` is listed in `.gitignore`, so your server addresses are not committed.
- If a server blocks ping, the script reports it as not reachable even if SSH works.
