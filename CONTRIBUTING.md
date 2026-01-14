# Contributing to Quick Delete

Thank you for your interest in contributing to Quick Delete! This document provides guidelines for contributors.

## Getting Started

### Prerequisites
- Windows 10 or Windows 11
- PowerShell 5.1 or later
- Git for Windows
- Administrator access for testing

### Development Setup
1. Fork the repository on GitLab
2. Clone your fork locally:
   ```bash
   git clone https://gitlab.com/YOUR_USERNAME/coding/powershell/quick-delete.git
   cd quick-delete
   ```
3. Create a new branch for your feature:
   ```bash
   git checkout -b feature/your-feature-name
   ```

## Contribution Guidelines

### Code Standards
- Use PowerShell best practices and conventions
- Include comments for complex logic
- Maintain consistent error handling patterns
- Follow existing code style and formatting

### Testing Requirements
- Test all changes with various folder types
- Verify error handling works correctly
- Test on both Windows 10 and Windows 11 if possible
- Ensure setup script works properly after changes

### Safety Considerations
- Never remove confirmation prompts without strong justification
- Maintain robust error handling
- Test with system folders and protected files
- Ensure no accidental data loss scenarios

## Submission Process

### Before Submitting
1. Test your changes thoroughly
2. Update documentation if needed
3. Ensure all scripts work as expected
4. Verify no breaking changes

### Creating Merge Requests
1. Push your changes to your fork
2. Create a merge request on GitLab
3. Provide clear description of changes
4. Include testing steps and results

### Code Review
- All contributions require review
- Address feedback promptly
- Maintain professional communication
- Focus on technical improvements

## Communication

**Important**: For all questions, discussions, or issues related to contributing, please use GitLab Issues. No email or direct messaging support is available.

- **Questions**: Open an issue with the "question" label
- **Bug Reports**: Open an issue with the "bug" label
- **Feature Requests**: Open an issue with the "enhancement" label
- **Merge Requests**: Use GitLab's merge request system

## Types of Contributions

### Bug Fixes
- Clearly describe the bug and reproduction steps
- Include before/after behavior
- Test edge cases and error conditions

### New Features
- Explain the use case and benefit
- Consider backward compatibility
- Update documentation and README
- Include usage examples

### Documentation
- Fix typos and grammatical errors
- Improve clarity and examples
- Update for new features
- Add troubleshooting information

## Security Considerations

If you discover a security vulnerability:
1. Do not open a public issue
2. Open a private issue on GitLab with "security" label
3. Provide detailed information about the vulnerability
4. Allow time for review and patching

## License

By contributing, you agree that your contributions will be licensed under the same MIT License as the project.

## Thank You

Contributions are what make the open-source community such an amazing place to learn, inspire, and create. Any contributions you make are greatly appreciated!
