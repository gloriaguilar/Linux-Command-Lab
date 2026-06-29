# 04 - Permissions and Ownership

## Objective

Learn how Linux file permissions and ownership work, and how to modify them using common administrative commands.

---

## Prerequisites

- Linux (Ubuntu/Debian or similar)
- Terminal
- Completion of the previous modules

---

## Exercise

### Tasks

- Create a file named `script.sh`.
- Display its permissions.
- Change the file permissions using `chmod`.
- Make the file executable.
- Change the owner of a file.
- Change the group assigned to a file.
- Display the current `umask` value.

---

## Directory Structure

```text
04-permissions-and-ownership/
└── script.sh
```

---

## Commands Used

```bash
# Create a file
touch script.sh

# View permissions
ls -l script.sh

# Make the file executable
chmod +x script.sh

# Set permissions using numeric mode
chmod 755 script.sh

# Change file owner
sudo chown username script.sh

# Change file group
sudo chgrp developers script.sh

# Display the default permission mask
umask
```

---

## Key Concepts

### File Permissions

Linux permissions are divided into three categories:

- **Owner (u)**
- **Group (g)**
- **Others (o)**

Each category has three permission types:

| Permission | Symbol | Value |
|------------|--------|------:|
| Read | r | 4 |
| Write | w | 2 |
| Execute | x | 1 |

Example:

```text
-rwxr-xr-x
```

| Section | Meaning |
|---------|---------|
| rwx | Owner |
| r-x | Group |
| r-x | Others |

---

### chmod

Changes file permissions.

Examples:

```bash
chmod +x script.sh
chmod 755 script.sh
chmod 644 script.sh
```

---

### chown

Changes the owner of a file.

```bash
sudo chown username script.sh
```

---

### chgrp

Changes the group assigned to a file.

```bash
sudo chgrp developers script.sh
```

---

### umask

Displays or sets the default permissions assigned to newly created files and directories.

```bash
umask
```

---

## Expected Result

```text
-rwxr-xr-x script.sh
```

The file should be executable by the owner and readable by everyone.

---

## Exercise Results

### View Permissions

```bash
$ ls -l script.sh
```

-rwxrwxrwx 1 root root 0 Jun 26 09:38 script.sh


### Display umask

```bash
$ umask
```

0022

---

## Skills Practiced

- Viewing file permissions
- Understanding Linux permission notation
- Making files executable
- Changing file ownership
- Changing file groups
- Working with `chmod`
- Working with `chown`
- Working with `chgrp`
- Understanding `umask`

---

## What I Learned

- How Linux permissions protect files.
- The difference between owners, groups, and others.
- How to modify permissions using symbolic and numeric modes.
- How ownership affects file access.
- How default permissions are assigned using `umask`.

---

## Bonus Challenge

1. Create a shell script named `backup.sh`.
2. Give only the owner permission to execute it.
3. Allow everyone to read the file.
4. Verify the permissions using `ls -l`.

Expected permissions:

```text
-rwxr--r--
```

---

## References

- `chmod` – Change file permissions
- `chown` – Change file ownership
- `chgrp` – Change file group ownership
- `ls -l` – Display detailed file permissions
- `umask` – Show or set default file permissions