# AWS CLI Installation Script

An automated bash script to install AWS CLI on Linux, macOS (Unix), and Windows systems with interactive menu selection.

## 📋 Features

- ✅ Automatic detection of existing AWS CLI installation
- ✅ Interactive OS selection menu
- ✅ Support for Linux, macOS, and Windows
- ✅ No admin/sudo installation option for macOS
- ✅ Automatic PATH configuration
- ✅ Installation verification
- ✅ Error handling with `set -euo pipefail`

## 🚀 Quick Start

### Prerequisites

**For Linux:**
- `curl` or `wget`
- `unzip`
- `sudo` access (for system-wide installation)

**For macOS:**
- `curl`
- Terminal access

**For Windows:**
- PowerShell or Command Prompt

### Installation

1. **Clone the repository:**
   ```bash
   git clone https://github.com/yourusername/aws-cli-installer.git
   cd aws-cli-installer
   ```

2. **Make the script executable:**
   ```bash
   chmod +x awscli-install.sh
   ```

3. **Run the script:**
   ```bash
   ./awscli-install.sh
   ```

4. **Follow the interactive prompts:**
   - Select your operating system (1: Linux, 2: macOS, 3: Windows)
   - Confirm installation (y/n)
   - Wait for installation to complete

## 📦 What Gets Installed

### Linux
- Downloads AWS CLI v2 for Linux (x86_64)
- Installs to `/usr/local/bin/aws`
- Requires `sudo` access

### macOS (Unix)
- Downloads AWS CLI v2 for macOS
- Installs to `~/aws-cli` (user directory, no sudo required)
- Automatically configures PATH in `.zshrc` or `.bash_profile`
- Detects your shell (zsh/bash) automatically

### Windows
- Provides PowerShell commands for manual installation
- Downloads AWS CLI v2 MSI installer
- Installs to user directory (no admin rights required)
- Requires terminal restart after installation

## 🔧 Post-Installation

After successful installation, configure AWS CLI with your credentials:

```bash
aws configure
```

You'll be prompted to enter:
- **AWS Access Key ID**
- **AWS Secret Access Key**
- **Default region name** (e.g., `us-east-1`, `ap-south-1`)
- **Default output format** (e.g., `json`, `yaml`, `text`, `table`)

## 📁 Installation Paths

| OS | Installation Path |
|---|---|
| Linux | `/usr/local/bin/aws` |
| macOS | `~/aws-cli/bin/aws` |
| Windows | `%USERPROFILE%\aws-cli\Amazon\AWSCLIV2\aws.exe` |

## ✅ Verification

The script automatically verifies the installation. You can also manually verify:

```bash
aws --version
```

Expected output:
```
aws-cli/2.x.x Python/3.x.x ...
```

## 🛠️ Troubleshooting

### "aws: command not found" after installation

**For macOS:**
```bash
# Reload your shell configuration
source ~/.zshrc   # for zsh
# OR
source ~/.bash_profile   # for bash

# Or simply restart your terminal
```

**For Linux:**
```bash
# Check if AWS CLI is installed
which aws

# If not found, try:
sudo /usr/local/bin/aws --version
```

**For Windows:**
- Restart your PowerShell/Command Prompt
- Verify PATH includes AWS CLI directory

### Permission denied errors

```bash
# Make script executable
chmod +x awscli-install.sh

# For Linux installation, ensure sudo access
sudo -v
```

### "unzip: command not found" (Linux)

```bash
# Ubuntu/Debian
sudo apt-get update && sudo apt-get install unzip

# RHEL/CentOS/Amazon Linux
sudo yum install unzip
```

## 🔄 Updating AWS CLI

### Linux
```bash
curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
unzip awscliv2.zip
sudo ./aws/install --update
```

### macOS
Re-run the installation script or manually:
```bash
curl "https://awscli.amazonaws.com/AWSCLIV2.pkg" -o "AWSCLIV2.pkg"
sudo installer -pkg AWSCLIV2.pkg -target /
```

### Windows
Download and run the latest MSI installer from AWS.

## 🗑️ Uninstallation

### Linux
```bash
sudo rm /usr/local/bin/aws
sudo rm /usr/local/bin/aws_completer
sudo rm -rf /usr/local/aws-cli
```

### macOS
```bash
rm -rf ~/aws-cli
# Remove from PATH (edit ~/.zshrc or ~/.bash_profile)
```

### Windows
```powershell
Remove-Item -Recurse -Force "$env:USERPROFILE\aws-cli"
# Remove from PATH via System Environment Variables
```

## 📚 Additional Resources

- [AWS CLI Official Documentation](https://docs.aws.amazon.com/cli/)
- [AWS CLI Command Reference](https://awscli.amazonaws.com/v2/documentation/api/latest/index.html)
- [AWS CLI Configuration Guide](https://docs.aws.amazon.com/cli/latest/userguide/cli-configure-files.html)

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📝 License

This project is open source and available under the [MIT License](LICENSE).

## ⚠️ Disclaimer

This script downloads and installs AWS CLI from official AWS sources. Always review scripts before running them on your system.

## 📧 Support

For issues, questions, or suggestions:
- Open an issue in the GitHub repository
- Check existing issues for solutions
- Refer to AWS CLI official documentation

---

**Made with ❤️ for easier AWS CLI installation**
