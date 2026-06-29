# 08 - Package Management

## Objective

Learn how to install, update, remove, and manage software packages using the APT package manager on Debian-based Linux distributions.

---

## Prerequisites

- Linux (Ubuntu/Debian or similar)
- Terminal
- Administrative privileges (`sudo`)
- Completion of the previous modules

---

## Exercise

### Tasks

- Update the package list.
- Upgrade installed packages.
- Search for a package.
- Install a package.
- Verify that the package is installed.
- Display package information.
- Remove a package.
- Remove unused dependencies.
- List installed packages.

---

## Commands Used

```bash
# Update package list
sudo apt update

# Upgrade installed packages
sudo apt upgrade

# Search for a package
apt search tree

# Install a package
sudo apt install tree

# Verify installation
tree --version

# Display package information
apt show tree

# List installed packages
apt list --installed

# Remove a package
sudo apt remove tree

# Remove unused dependencies
sudo apt autoremove

# Display package status
dpkg -l
```

---

## Key Concepts

### apt update

Downloads the latest package information from the configured repositories.

```bash
sudo apt update
```

> This command **does not install updates**. It only refreshes the package index.

---

### apt upgrade

Installs the latest available versions of installed packages.

```bash
sudo apt upgrade
```

---

### apt search

Searches for packages available in the repositories.

```bash
apt search tree
```

---

### apt install

Installs a package.

```bash
sudo apt install tree
```

---

### apt show

Displays detailed information about a package.

```bash
apt show tree
```

---

### apt remove

Removes an installed package while preserving configuration files.

```bash
sudo apt remove tree
```

---

### apt autoremove

Removes packages that were automatically installed but are no longer needed.

```bash
sudo apt autoremove
```

---

### dpkg

Displays installed packages managed by Debian.

```bash
dpkg -l
```

---

## Expected Result

Example:

```bash
$ tree --version
```

```text
tree v2.1.0
```

Searching for a package:

```bash
$ apt search tree
```

```text
tree - displays directory tree
```

---

## Exercise Results

### Update Package List

```bash
$ sudo apt update
```



---

### Search Package

```bash
$ apt search tree
```

389-ds-base/resolute 3.1.2+vendor1-2 amd64
  389 Directory Server suite - server

ack/resolute 3.8.1-1 all
  grep-like program specifically for large source trees

acpica-tools/resolute 20251212-1 amd64
  ACPICA tools for the development and debug of ACPI tables

adql-java/resolute 2.0~beta+ds-5 all
  Parse, manipulate and translate ADQL queries with Java

altree/resolute 1.3.2-4build1 amd64
  program to perform phylogeny-based association and localization analysis

altree-examples/resolute 1.3.2-4build1 all
  example files for ALTree

animals/resolute 202601041054Z-1 amd64
  Traditional AI animal guessing engine using a binary tree DB

antlr3-gunit-maven-plugin/resolute 3.5.3-4 all
  Maven plugin for gUnit, a unit test framework for ANTLR grammars

antlr4/resolute 4.9.2-3build1 all
  ANTLR Parser Generator

antlr4-doc/resolute 4.9.2-3build1 all
  ANTLR Parser Generator (documentation)

antlr4-maven-plugin/resolute 4.9.2-3build1 all
  Maven plugin for ANTLR 4

apel/resolute 10.8+0.20220720-1build1 all
  portable library for emacsen

appmenu-registrar/resolute 25.04-1build1 amd64
  Appmenu DBusMenu registrar

appstream-compose/resolute 1.1.2-1 amd64
---

### Installed Package

```bash
$ tree --version
```

Command 'tree' not found, but can be installed with:
sudo snap install tree  # version 2.1.3+pkg-5852, or
sudo apt  install tree  # version 2.3.1-1
See 'snap info tree' for additional versions.
---

### Installed Packages

```bash
$ dpkg -l
```

+-- Desired=Unknown/Install/Remove/Purge/Hold
|+- Status=Not/Inst/Conf-files/Unpacked/halF-conf/Half-inst/trig-aWait/Trig-pend
||+ Err?=(none)/Reinst-required (Status,Err: uppercase=bad)
||| Name                              Version                                    Architecture Description
+++-=================================-==========================================-============-=============================================================>
ii  adduser                           3.153ubuntu1                               all          add and remove users and groups
ii  adwaita-icon-theme                50.0-1                                     all          default icon theme of GNOME
ii  apparmor                          5.0.0~beta1-0ubuntu7                       amd64        user-space parser utility for AppArmor
ii  apport                            2.34.0-0ubuntu2                            all          automatically generate crash reports for debugging
ii  apport-core-dump-handler          2.34.0-0ubuntu2                            all          Kernel core dump handler for Apport
ii  apport-symptoms                   0.25build1                                 all          symptom scripts for apport
ii  appstream                         1.1.2-1                                    amd64        Software component metadata management
ii  apt                               3.2.0                                      amd64        commandline package manager
ii  at-spi2-common                    2.60.0-1                                   all          Assistive Technology Service Provider Interface (common files)
ii  at-spi2-core                      2.60.0-1                                   amd64        Assistive Technology Service Provider Interface (D-Bus core)
ii  base-files                        14ubuntu6                                  amd64        Debian base system miscellaneous files
ii  base-passwd                       3.6.8                                      amd64        Debian base system master password and group files
ii  bash                              5.3-2ubuntu1                               amd64        GNU Bourne Again SHell
ii  bash-completion                   1:2.16.0-8build1                           all          programmable completion for the bash shell
ii  bc                                1.07.1-4build1                             amd64        GNU bc arbitrary precision calculator language
ii  binutils                          2.46-3ubuntu2                              amd64        GNU assembler, linker and binary utilities
ii  binutils-common:amd64             2.46-3ubuntu2                              amd64        Common files for the GNU assembler, linker and binary utiliti>
ii  binutils-x86-64-linux-gnu         2.46-3ubuntu2                              amd64        GNU binary utilities, for x86-64-linux-gnu target
ii  bsdextrautils                     2.41.3-3ubuntu2                            amd64        extra utilities from 4.4BSD-Lite
ii  bsdutils                          1:2.41.3-3ubuntu2                          amd64        basic utilities from 4.4BSD-Lite
ii  bubblewrap                        0.11.1-1ubuntu0.1                          amd64        utility for unprivileged chroot and namespace manipulation
ii  byobu                             6.11-0ubuntu3                              all          text window manager, shell multiplexer, integrated DevOps env>
ii  ca-certificates                   20260601~26.04.1                           all          Common CA certificates
ii  chrony                            4.8-2ubuntu1                               amd64        Versatile implementation of the Network Time Protocol
ii  cloud-guest-utils                 0.33-1build1                               all          cloud guest utilities
ii  cloud-init                        26.1-0ubuntu2                              all          initialization and customization tool for cloud instances
ii  cloud-init-base                   26.1-0ubuntu2                              all          initialization and customization tool for cloud instances
ii  command-not-found                 23.04.0build1                              all          Suggest installation of packages in interactive bash sessions
ii  console-setup                     1.237ubuntu3                               all          console font and keymap setup program
ii  console-setup-linux               1.237ubuntu3                               all          Linux specific part of console-setup
ii  coreutils                         9.5-1ubuntu2+0.0.0~ubuntu25                all          coreutils meta package
ii  coreutils-from-uutils             0.0.0~ubuntu25                             all          coreutils from the uutils project
ii  cron                              3.0pl1-200ubuntu1                          amd64        process scheduling daemon
ii  cron-daemon-common                3.0pl1-200ubuntu1                          all          process scheduling daemon's configuration files
ii  curl                              8.18.0-1ubuntu2.1                          amd64        command line tool for transferring data with URL syntax
---

## Skills Practiced

- Updating repositories
- Installing software
- Upgrading packages
- Removing software
- Cleaning unused packages
- Searching repositories
- Viewing package information
- Managing installed applications

---

## What I Learned

- How Linux package managers work.
- The difference between updating repositories and upgrading software.
- How to install and remove applications.
- How to search available packages.
- How to inspect package information.

---

## Bonus Challenge

Complete the following tasks:

1. Install the `tree` package.
2. Verify that it was installed correctly.
3. Use `tree` to display the structure of one of your previous modules.
4. Remove the package.
5. Clean unnecessary dependencies.

---

## Common Interview Questions

### What is the difference between `apt update` and `apt upgrade`?

- `apt update` refreshes the list of available packages from the repositories.
- `apt upgrade` installs the latest versions of the packages already installed.

---

### What does `apt autoremove` do?

It removes packages that were installed automatically as dependencies but are no longer required.

---

### What is `dpkg`?

`dpkg` is the low-level package management tool used by Debian-based systems. The `apt` command uses `dpkg` internally to install and manage `.deb` packages.

---

### Why use `apt search`?

It allows you to search for available software packages before installing them.

---

## References

- `apt update` – Update package lists
- `apt upgrade` – Upgrade installed packages
- `apt install` – Install packages
- `apt remove` – Remove packages
- `apt autoremove` – Remove unused dependencies
- `apt search` – Search available packages
- `apt show` – Display package information
- `dpkg` – Debian package management tool