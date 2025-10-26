#!/bin/bash

set -euo pipefail #to check for failures in script for unnamed variable or invalid syntax


if command -v aws &>/dev/null; then
        echo "aws cli is already installed with version $(aws --version)"
        exit 0
else
        echo "AWSCLI not found.. Proceeding with installation guide"

        while true; do

                echo "Select your operating system"
                echo "1) Linux"
                echo "2) Unix(Macos)"
                echo "3) Windows"

                read -p "Select your operation system ? (1/2/3)" os_choice

                selected_os=""

                case $os_choice in

                1)

                        selected_os="linux"
                        break
                        ;;

                2)
                        selected_os="Unix(Macos)"
                        break
                        ;;

                3)
                        selected_os="windows"
                        break
                        ;;

                *)

                        echo "Invalid choice. Exiting installation guide"
                ;;

                esac

        done

        echo "You have selected: $selected_os"

        read -p "Do you want to install AWS CLI for $selected_os now? (y/n): " confirm_install

        if [[ "$confirm_install" =~ ^[Yy]$ ]]; then # Check if input starts with Y or y
        echo "Starting installation for $selected_os..."
        case $selected_os in
                "linux")
                        echo "Proceeding with Linux installation steps..."
                        sudo apt-get update
                        sudo apt-get install unzip
                        # Download the AWS CLI installation file
                        curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"

                        # Unzip the installer
                        unzip awscliv2.zip

                        # Run the install script
                        sudo ./aws/install

                        # Verify the installation
                        aws --version
                 ;;
                "Unix(Macos)")

                        echo "Proceeding with Unix/macOS installation steps..."

                        INSTALL_DIR="$HOME/aws-cli"
                        BIN_DIR="$INSTALL_DIR/bin"

                        echo "Creating installation directory at $INSTALL_DIR..."
                        mkdir -p "$INSTALL_DIR"

                        # Download the installer
                        curl -s "https://awscli.amazonaws.com/AWSCLIV2.pkg" -o "/tmp/AWSCLIV2.pkg"

                        # Extract without installing system-wide
                        pkgutil --expand /tmp/AWSCLIV2.pkg /tmp/AWSCLIV2

                        echo "Extracting payload..."
                        cd /tmp/AWSCLIV2

                        tar -xf aws-cli.pkg/Payload -C "$INSTALL_DIR/"

                        echo "Organizing files..."
                        if [ -d "$INSTALL_DIR/aws-cli" ]; then
                                mv "$INSTALL_DIR/aws-cli"/* "$INSTALL_DIR/"
                                rm -rf "$INSTALL_DIR/aws-cli"
                        fi

                        echo "Configuring PATH..."

                        # Detect shell and configure accordingly
                        SHELL_CONFIG=""
                        if [ -n "$ZSH_VERSION" ] || [ "$SHELL" = "/bin/zsh" ]; then
                                SHELL_CONFIG="$HOME/.zshrc"
                        elif [ -n "$BASH_VERSION" ] || [ "$SHELL" = "/bin/bash" ]; then
                                if [ -f "$HOME/.bash_profile" ]; then
                                        SHELL_CONFIG="$HOME/.bash_profile"
                                else
                                        SHELL_CONFIG="$HOME/.bashrc"
                                fi
                        fi

                        # Add PATH if not already present
                        if [ -n "$SHELL_CONFIG" ]; then
                                if ! grep -q "aws-cli/bin" "$SHELL_CONFIG" 2>/dev/null; then
                                        echo "" >> "$SHELL_CONFIG"
                                        echo "# AWS CLI Path" >> "$SHELL_CONFIG"
                                        echo "export PATH=\$HOME/aws-cli/bin:\$PATH" >> "$SHELL_CONFIG"
                                        echo "Added AWS CLI to PATH in $SHELL_CONFIG"
                                else
                                        echo "AWS CLI path already exists in $SHELL_CONFIG"
                                fi
                        fi

                        # Add to current session PATH
                        export PATH="$BIN_DIR:$PATH"

                        # Clean up downloaded files
                        echo "Cleaning up temporary files..."
                        rm -rf /tmp/AWSCLIV2.pkg /tmp/AWSCLIV2
                 ;;
                "windows")
                    echo "Proceeding with Windows installation steps..."
                    echo "Windows installation requires PowerShell."
                    echo "Please run the following in PowerShell:"
                    echo ""
                    echo 'Invoke-WebRequest -Uri "https://awscli.amazonaws.com/AWSCLIV2.msi" -OutFile "$env:TEMP\AWSCLIV2.msi"'
                    echo 'msiexec /i "$env:TEMP\AWSCLIV2.msi" /qn'
                    echo ""
                    echo "After installation completes, restart your terminal and verify with: aws --version"
                    exit 0
                    ;;
        esac

        # Verification (inside the if block)
        echo "Verifying AWS CLI installation..."
        if command -v aws &> /dev/null; then
            aws --version
            echo "Installation process completed successfully."
        else
            echo "Error: AWS CLI installation verification failed."
            exit 1
        fi
    else
        echo "Installation cancelled by user."
        exit 0
    fi

fi
