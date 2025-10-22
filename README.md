# SSH Copy ID for Windows

A PowerShell implementation of the `ssh-copy-id` utility for Windows systems. This tool copies your SSH public key to remote hosts to enable passwordless SSH authentication.

## Features

- 🔑 Automatic SSH public key detection
- 🖥️ Native PowerShell implementation for Windows
- 🔒 Secure credential handling
- 📁 Support for multiple key types (RSA, Ed25519, ECDSA)
- ⚙️ Configurable ports and custom key files
- 🛡️ Comprehensive error handling

## Prerequisites

- Windows 10/11 with PowerShell 5.1+ or PowerShell Core
- SSH client (included in Windows 10/11 or install OpenSSH)
- SSH key pair (generate with `ssh-keygen`)

## Installation

1. Clone this repository or download the scripts
2. Ensure PowerShell execution policy allows script execution:
   ```powershell
   Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
   ```

## Usage

### Basic Usage

```powershell
# Copy SSH key to remote host
.\ssh-copy-id.ps1 username@hostname

# Example
.\ssh-copy-id.ps1 joshkerr@server.local
```

### Advanced Usage

```powershell
# Use custom SSH key file
.\ssh-copy-id.ps1 -Target user@host -IdentityFile ~/.ssh/id_ed25519.pub

# Use custom port
.\ssh-copy-id.ps1 -Target user@host -Port 2222

# Simple version (streamlined)
.\ssh-copy-id-simple.ps1 user@host
```

## Scripts Included

### ssh-copy-id.ps1
Full-featured version with comprehensive options:
- Automatic key detection
- Custom key file support
- Port configuration
- Detailed error messages
- Fallback instructions

### ssh-copy-id-simple.ps1
Streamlined version for quick usage:
- Minimal configuration
- Fast execution
- Essential functionality only

## How It Works

1. **Key Detection**: Automatically finds your SSH public key in `~/.ssh/`
2. **Connection**: Connects to the remote host via SSH
3. **Authentication**: Prompts for your password securely
4. **Key Installation**: Creates `~/.ssh/authorized_keys` and adds your public key
5. **Permissions**: Sets correct file permissions (700 for .ssh, 600 for authorized_keys)

## Supported Key Types

The script automatically detects these SSH key types in order of preference:
- `id_rsa.pub` (RSA)
- `id_ed25519.pub` (Ed25519) 
- `id_ecdsa.pub` (ECDSA)
- `id_dsa.pub` (DSA)

## Generating SSH Keys

If you don't have SSH keys yet:

```bash
# Generate Ed25519 key (recommended)
ssh-keygen -t ed25519 -C "your.email@example.com"

# Generate RSA key (legacy compatibility)
ssh-keygen -t rsa -b 4096 -C "your.email@example.com"
```

## Troubleshooting

### Common Issues

**"No SSH public key found"**
- Generate SSH keys with `ssh-keygen`
- Ensure keys are in `~/.ssh/` directory

**"Connection refused"**
- Verify the hostname/IP is correct
- Check if SSH service is running on remote host
- Confirm the port (default 22)

**"Permission denied"**
- Verify username and password
- Check if SSH key authentication is enabled on remote host

### Manual Installation

If the script fails, you can manually copy your key:

1. Copy your public key content:
   ```powershell
   Get-Content ~/.ssh/id_rsa.pub
   ```

2. SSH to the remote host:
   ```bash
   ssh username@hostname
   ```

3. Add the key manually:
   ```bash
   mkdir -p ~/.ssh
   chmod 700 ~/.ssh
   echo "YOUR_PUBLIC_KEY_HERE" >> ~/.ssh/authorized_keys
   chmod 600 ~/.ssh/authorized_keys
   ```

## Security Notes

- The script uses secure credential prompting
- Passwords are not stored or logged
- SSH host key verification can be bypassed for convenience (configurable)
- Always verify you're connecting to the correct host

## Contributing

Feel free to submit issues, feature requests, or pull requests to improve this tool.

## License

This project is open source. Feel free to use, modify, and distribute.

## Author

Created as a Windows alternative to the Unix `ssh-copy-id` utility.