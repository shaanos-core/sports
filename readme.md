# ShaanOS Packages Repository

Official package repository for ShaanOS - A rolling release Linux distribution built on Alpine Linux, designed for performance and developer productivity.

## About ShaanOS

ShaanOS is a rolling release operating system based on Alpine Linux that follows a similar continuous update philosophy to Arch Linux. Built with speed, security, and control in mind, ShaanOS leverages Alpine's lightweight musl libc and BusyBox foundation while providing cutting-edge tools optimized for modern development workflows.

## Repository Structure

This repository contains APKBUILD files and configurations for all official ShaanOS packages:

```
sports/
├── alpine-conf/          # Alpine configuration tools
├── alpine-keys/          # Repository signing keys
├── apk-tools/           # APK package manager
├── busybox/             # Core utilities
├── linux-pam/           # Authentication framework
├── musl/                # C standard library
├── openrc/              # Init system
├── perl/                # Perl programming language
├── shaan-base/          # ShaanOS base metapackage
├── shaan-baselayout/    # Base system layout and configuration
├── shaan-setup/         # System installation and setup tools
└── shaan-wbdev/         # Web Developer Edition metapackage
```

## Package Management

ShaanOS uses the **APK (Alpine Package Keeper)** package management system:

```bash
# Update package index
apk update

# Upgrade all packages
apk upgrade

# Install a package
apk add package-name

# Remove a package
apk del package-name

# Search for packages
apk search search-term

# Show package information
apk info package-name
```

## Building Packages

### Prerequisites

- ShaanOS installation or Alpine Linux build environment
- `alpine-sdk` package installed
- Properly configured abuild environment

### Setup Build Environment

```bash
# Install development tools
apk add alpine-sdk

# Add your user to abuild group
addgroup $USER abuild

# Generate signing keys
abuild-keygen -a -i
```

### Build Process

1. Clone this repository:
```bash
git clone https://github.com/shaanos-core/sports.git
cd packages
```

2. Navigate to the package directory:
```bash
cd package-name
```

3. Build the package:
```bash
abuild -r
```

The built package will be placed in `~/packages/`.

### APKBUILD Structure

Each package directory contains:
- **APKBUILD** - Package build script
- **patches/** - Source code patches (if needed)
- ***.initd** - OpenRC init scripts
- ***.confd** - Service configuration files
- Other package-specific files

## ShaanOS Specific Packages

### shaan-base
Core metapackage that defines the base ShaanOS system. Depends on essential system components.

### shaan-baselayout
Provides the base directory structure and system configuration files:
- `/etc/profile` - Shell environment
- `/etc/inittab` - Init configuration
- `/etc/group`, `/etc/passwd` - User/group templates
- Cron and module loading configurations

### shaan-setup
System installation and disk setup utilities:
- `shaan-setup` - Interactive system installer
- `shaan-sdisk` - Disk partitioning helper

### shaan-wbdev (Web Developer Edition)
Comprehensive web development environment with pre-configured tools:
- **Docker** with optimized daemon configuration
- **Node.js** and npm
- **Neovim** with development plugins
- Development scripts: `dev-start`, `dev-stop`, `dev-info`
- Custom MOTD and environment setup
- Automatic first-boot configuration

## Contributing

We welcome contributions to improve and expand the ShaanOS package ecosystem!

### Submission Guidelines

1. **Fork the repository** and create a feature branch
2. **Follow Alpine APKBUILD standards**: Reference [Alpine Wiki](https://wiki.alpinelinux.org/wiki/APKBUILD_Reference)
3. **Test thoroughly**: Build and test on ShaanOS before submission
4. **Include checksums**: Use `abuild checksum` to generate
5. **Document changes**: Write clear commit messages
6. **Submit a Pull Request**: Describe changes and testing performed

### APKBUILD Requirements

```bash
# Contributor: Your Name <your@email.com>
# Maintainer: Your Name <your@email.com>
pkgname=package-name
pkgver=1.0.0
pkgrel=0
pkgdesc="Package description"
url="https://upstream-url.com"
arch="all"
license="LICENSE-NAME"
depends="dependency1 dependency2"
makedepends="build-dependency1"
source="$pkgname-$pkgver.tar.gz"
builddir="$srcdir/$pkgname-$pkgver"

build() {
    # Build commands
}

package() {
    # Installation commands
}

sha512sums="..."
```

### Code Review Process

1. Automated APKBUILD syntax validation
2. Build testing on multiple architectures
3. Security and quality review by maintainers
4. Final approval and merge by core team

## Rolling Release Model

ShaanOS follows a **rolling release** model:

- ✅ Always access to the latest software
- ✅ No major version upgrades needed
- ✅ Rapid security patches
- ✅ Stability through extensive testing

Updates are synchronized with Alpine Linux's testing cycle while maintaining ShaanOS-specific enhancements.

## System Architecture

### Base System
- **Kernel**: Linux kernel with performance optimizations
- **Init System**: OpenRC for fast boot and service management
- **C Library**: musl libc for minimal size and security
- **Core Utilities**: BusyBox with ShaanOS-specific patches
- **Package Manager**: APK with rolling release repository

### Security Features
- Repository signature verification via alpine-keys
- Mandatory package signing
- Regular security updates
- Minimal attack surface

## Web Developer Edition Features

The `shaan-wbdev` package provides:

- **Containerization**: Docker with optimized configuration
- **Runtime**: Node.js LTS with global package support
- **Editor**: Neovim with LSP and syntax highlighting
- **Automation**: Helper scripts for common development tasks
- **Environment**: Pre-configured shell and development tools

Installation:
```bash
apk add shaan-wbdev
```

## Repository Mirrors

Official package mirrors for faster downloads:

- Primary: `https://dl-os.shaanvision.com.tr`
- Primary 2: `https://dl-os.shvn.tr`
- Mirror configuration: `/etc/apk/repositories`

Example `/etc/apk/repositories`:
```
https://dl-os.shvn.tr/core
https://dl-cdn.alpinelinux.org/alpine/latest-stable/main/
https://dl-cdn.alpinelinux.org/alpine/latest-stable/community/
```

## Development Tools

### Local Repository Setup

Create a local repository for testing:

```bash
# Set repository path
export REPODEST=~/packages

# Build package
cd package-name
abuild -r

# Index repository
apk index -o $REPODEST/APKINDEX.tar.gz $REPODEST/*.apk
abuild-sign -k ~/.abuild/*.rsa $REPODEST/APKINDEX.tar.gz
```

### Testing Packages

```bash
# Add local repository
echo "/home/$USER/packages" >> /etc/apk/repositories

# Update and install
apk update
apk add your-package
```

## Support & Community

- **Website**: [os.shaanvision.com.tr](https://os.shaanvision.com.tr)
- **Issue Tracker**: [GitHub Issues](https://github.com/shaanos-core/packages/issues)
- **Alpine Linux Wiki**: [wiki.alpinelinux.org](https://wiki.alpinelinux.org)

## Security

To report security vulnerabilities:
- Email: destek@shvn.tr
- Do not open public issues for security concerns

## Package Maintainers

Package maintainers are responsible for:
- Keeping packages updated
- Reviewing and testing security patches
- Responding to bug reports
- Following Alpine Linux security advisories

## License

Individual packages are licensed according to their upstream projects. Build scripts (APKBUILDs) and ShaanOS-specific configurations are released under the MIT License unless otherwise specified.

## Upstream Sources

ShaanOS is built upon:
- **Alpine Linux** - Base distribution and package ecosystem
- **musl libc** - Lightweight C standard library
- **BusyBox** - Core Unix utilities
- **OpenRC** - Dependency-based init system

## Acknowledgments

Special thanks to:
- Alpine Linux community and maintainers
- musl libc project
- BusyBox project
- All open source contributors

---

**ShaanOS** - Designed for Performance and Power

*Rolling release distribution for developers who value speed, security, and control.*

**Built on Alpine Linux | Powered by APK | Continuously Updated**
