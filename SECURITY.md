# Security Policy

## Supported Versions

| Version | Supported          |
|---------|--------------------|
| 1.0.x   | :white_check_mark: |

## Reporting a Vulnerability

If you discover a security vulnerability in Quick Delete, please report it responsibly.

### How to Report

**Important**: For security issues, do not open a public issue. Instead:

1. Open a **private issue** on GitLab: https://gitlab.com/Angelo_E_DZ/coding/powershell/quick-delete/-/issues
2. Use the title format: `Security: [Brief Description]`
3. Provide detailed information about the vulnerability
4. Include steps to reproduce if applicable
5. Describe potential impact

### What to Include

- **Vulnerability Description**: Clear explanation of the security issue
- **Affected Versions**: Which versions are impacted
- **Reproduction Steps**: Detailed steps to reproduce the vulnerability
- **Impact Assessment**: Potential security implications
- **Suggested Fix** (optional): Any recommendations for addressing the issue

### Response Timeline

- **Initial Response**: Within 48 hours of receiving the report
- **Assessment**: Within 7 days for initial evaluation
- **Fix Timeline**: Depends on severity and complexity
- **Public Disclosure**: After fix is released and coordinated disclosure

### Security Features

Quick Delete includes several security measures:

- **Confirmation Prompts**: Prevents accidental deletions
- **Administrator Validation**: Setup requires administrator privileges
- **Path Validation**: Safe handling of file paths
- **Error Handling**: Prevents information disclosure through errors
- **No Network Access**: Scripts operate locally without external connections

### Best Practices for Users

- Always review the folder path before confirming deletion
- Run setup scripts only from trusted sources
- Keep PowerShell execution policies appropriate for your environment
- Test with non-critical folders first
- Backup important data before using deletion utilities

### Disclosure Policy

We follow responsible disclosure principles:

1. **Private Reporting**: Security issues reported privately
2. **Coordination**: Work with reporters to understand and fix issues
3. **Timely Response**: Prompt acknowledgment and assessment
4. **Credit**: Acknowledge reporters who follow responsible disclosure
5. **Public Disclosure**: Announce fixes after appropriate coordination

### Security-Related Features

- Input validation and sanitization
- Safe file system operations
- Privilege requirement validation
- Error message sanitization
- No external dependency vulnerabilities

## Contact

For security-related matters:
- **Private Issues**: https://gitlab.com/Angelo_E_DZ/coding/powershell/quick-delete/-/issues
- **Label**: Use "security" for private security issues

No email or direct messaging support is available for security reports.
