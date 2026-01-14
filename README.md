# Quick Delete 🗑️

A fast and secure Windows folder deletion utility with right-click context menu integration

![License](https://img.shields.io/badge/license-MIT-blue.svg)
![PowerShell](https://img.shields.io/badge/PowerShell-5.1%2B-blue.svg)
![Platform](https://img.shields.io/badge/platform-Windows-lightgrey.svg)

## Features ✨

- **One-Click Deletion**: Right-click any folder and select "Quick Delete" for instant removal
- **Safe Operation**: Confirmation prompts prevent accidental deletions
- **Robust Handling**: Effectively deletes locked or stubborn folders that Windows Explorer cannot remove
- **Error Handling**: Comprehensive error reporting with clear feedback
- **Seamless Integration**: Adds to Windows context menu with custom icon
- **No Dependencies**: Pure PowerShell - no additional software required

## Tech Stack / Built With 🛠️

- ![PowerShell](https://img.shields.io/badge/PowerShell-5.1%2B-blue.svg) PowerShell 5.1+
- ![Windows](https://img.shields.io/badge/Windows-10%2B-lightgrey.svg) Windows 10/11
- ![Registry](https://img.shields.io/badge/Windows%20Registry-Integration-green.svg) Windows Registry Integration

## Prerequisites

- Windows 10 or Windows 11
- PowerShell 5.1 or later (included with Windows)
- Administrator privileges for installation

## Installation 📥

1. **Clone the repository:**
   ```bash
   git clone https://gitlab.com/Angelo_E_DZ/coding/powershell/quick-delete.git
   cd quick-delete
   ```

2. **Run the setup script as Administrator:**
   - Right-click `quick_delete_setup.ps1`
   - Select "Run with PowerShell" or "Run as Administrator"
   - Follow the prompts to complete installation

The setup script will:
- Add the script directory to your PATH
- Create the right-click context menu entry
- Set up the custom icon

## Usage / Quick Start ⚡

### Basic Usage
1. Right-click any folder in Windows Explorer
2. Select "Quick Delete" from the context menu
3. Confirm deletion when prompted (type 'y' and press Enter)
4. Wait for completion and press Enter to close

### Command Line Usage
```powershell
# Direct execution from PowerShell
quick_delete.ps1 -folderPath "C:\path\to\folder"

# Using absolute path
powershell.exe -File "C:\path\to\quick_delete.ps1" -folderPath "C:\folder\to\delete"
```

## Project Structure 📂

```
quick-delete/
├── quick_delete.ps1          # Main deletion script
├── quick_delete_setup.ps1    # Installation and setup script
├── icon.ico                  # Custom icon for context menu
├── .gitignore               # Git ignore file
└── README.md                # This documentation
```

## Configuration 🔧

The utility requires minimal configuration:

- **Confirmation Prompt**: Enabled by default for safety
- **Error Handling**: Built-in exception handling with detailed error messages
- **Path Integration**: Automatically added to PATH during setup

No additional configuration files or environment variables are needed.

## Development / Running Locally 🏗️

### Testing the Script
```powershell
# Test the deletion script directly
.\quick_delete.ps1 -folderPath "C:\test\folder"

# Test with a safe folder first
.\quick_delete.ps1 -folderPath "C:\temp\test-folder"
```

### Development Setup
1. Clone the repository
2. Make changes to the PowerShell scripts
3. Test modifications in a safe environment
4. Run setup script to reinstall with changes

### Script Modification Guidelines
- Maintain the confirmation prompt for safety
- Preserve error handling mechanisms
- Test thoroughly before deployment
- Update documentation for any new features

## Testing 🧪

### Safety Testing
Always test with non-critical folders first:
```powershell
# Create a test folder
New-Item -Path "C:\temp\test-delete" -ItemType Directory

# Test deletion
.\quick_delete.ps1 -folderPath "C:\temp\test-delete"
```

### Error Scenarios
- Test with non-existent paths
- Test with system-protected folders
- Test with folders containing locked files

## Building for Production 🏭

This project uses PowerShell scripts directly - no compilation required. For distribution:

1. Ensure all scripts are signed (if required by your environment)
2. Test on target Windows versions
3. Package files for distribution
4. Include installation instructions

## Deployment 🚀

### End-User Deployment
- Distribute the entire folder containing all files
- Users run `quick_delete_setup.ps1` as Administrator
- No additional deployment steps required

### Enterprise Deployment
- Test in your Windows environment
- Consider PowerShell execution policies
- May need to adjust for enterprise security settings

## Contributing 🤝

We welcome contributions! Please follow these guidelines:

1. **Fork the repository** and create a feature branch
2. **Test thoroughly** with various folder types and scenarios
3. **Maintain compatibility** with Windows 10/11 and PowerShell 5.1+
4. **Update documentation** for any new features or changes

**Important**: For all questions, bug reports, feature requests, or discussions, please open an issue on GitLab Issues. No email or direct messaging support is available.

## License 📄

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

![License](https://img.shields.io/badge/license-MIT-blue.svg)

## Support & Contact 👋

For any questions, bug reports, feature requests, or security concerns, please open an issue on GitLab: https://gitlab.com/Angelo_E_DZ/coding/powershell/quick-delete/-/issues

No email or direct messaging support is available.

## Acknowledgments 🙏

- Thanks to the PowerShell community for inspiration and best practices
- Built to solve the common Windows folder deletion frustrations
- Designed with user safety and simplicity in mind
