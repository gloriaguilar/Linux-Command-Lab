# 17 - SSH and Remote Access

## Objective

Learn how to securely connect to remote Linux systems, transfer files, and authenticate using SSH keys.

---

## Prerequisites

- Linux (Ubuntu/Debian or similar)
- Terminal
- Completion of the previous modules

---

## Exercise

### Tasks

- Generate an SSH key pair.
- View the public key.
- Connect to a remote server.
- Copy files to a remote server.
- Copy files from a remote server.
- Synchronize directories.

---

## Commands Used

```bash
# Generate SSH keys
ssh-keygen

# View public key
cat ~/.ssh/id_rsa.pub

# Connect to a remote server
ssh user@hostname

# Copy files to a server
scp file.txt user@hostname:/home/user/

# Copy files from a server
scp user@hostname:/home/user/file.txt .

# Synchronize directories
rsync -av project/ user@hostname:/home/user/project/
```

---

## Key Concepts

### ssh

Securely connects to another computer.

```bash
ssh user@hostname
```

---

### ssh-keygen

Creates a public/private SSH key pair.

```bash
ssh-keygen
```

---

### scp

Securely copies files using SSH.

```bash
scp file.txt user@hostname:/home/user/
```

---

### rsync

Synchronizes files efficiently between systems.

```bash
rsync -av source/ destination/
```

---

## Expected Result

Successfully establish an SSH connection and transfer files securely.

---

## Exercise Results

### Generate SSH Keys

```bash
$ ssh-keygen
```

The key's randomart image is:
+--[ED25519 256]--+
|    .o *=oB .oo. |
|     oB+=@ X oo .|
|    ..o+*.% o. ..|
|     ..+ O oo . .|
|      o S E...   |
|       . =       |
|        .        |
|                 |
|                 |
+----[SHA256]-----+
---

### SSH Connection

```bash
$ ssh user@hostname
```

---

## Skills Practiced

- Remote access
- SSH authentication
- File transfers
- SSH key management
- Directory synchronization

---

## What I Learned

- How SSH secures remote connections.
- The difference between password and key-based authentication.
- How to transfer files securely.
- Why `rsync` is commonly used for backups and deployments.

---

## Bonus Challenge

Generate an SSH key pair and configure passwordless authentication to a virtual machine or another Linux system.

---

## Common Interview Questions

### Why is SSH preferred over Telnet?

SSH encrypts all communication, while Telnet sends data in plain text.

### What is the purpose of `rsync`?

`rsync` efficiently synchronizes files by transferring only the differences between source and destination.

---

## References

- `ssh`
- `ssh-keygen`
- `scp`
- `rsync`