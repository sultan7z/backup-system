# Backup System

Automated backup system with encryption using Bash and GPG.

## Features

- Automated backup of important files
- GPG encryption for security
- Timestamped backups
- Easy restore functionality
- Logging system

## Requirements

- Linux (Ubuntu/Debian/Kali)
- tar
- gpg
- bash

## Installation
```bash
git clone https://github.com/sultan7z/backup-system.git
cd backup-system
chmod +x backup.sh restore.sh
```

## Usage

### Create Backup
```bash
./backup.sh
```

### Restore Backup
```bash
./restore.sh
```

Backups are saved in `backups/` directory.
Logs are saved in `backup.log`.

## Configuration

Edit `backup.sh` to change:
- `BACKUP_SOURCE`: Directory to backup
- `GPG_EMAIL`: Your GPG key email

## Setup GPG Key
```bash
gpg --gen-key
```

Follow the prompts to create your key.

## Author

Sultan

## License

MIT
