# 01 - Files and Directories

## Objective

Learn the fundamental Linux commands used to navigate the filesystem and manage files and directories.

---

## Prerequisites

- Linux (Ubuntu/Debian or similar)
- Terminal
- Basic knowledge of command-line navigation

---

## Exercise

### Tasks

- Create `readme.txt` inside the `files` directory.
- Create `data.txt` using an absolute path.
- Create `info.txt` in the project root directory.
- List all files.
- View file contents.

---

## Directory Structure

```text
01-files-and-directories/
├── files/
│   ├── readme.txt
│   └── data.txt
└── info.txt
```

---

## Commands Used

```bash
# Create a directory
mkdir files

# Create a file using a relative path
touch files/readme.txt

# Create a file using an absolute path
touch /home/user/linux-command-lab/01-files-and-directories/files/data.txt

# Create a file in the current directory
touch info.txt

# List files
ls -la

# View file contents
cat files/readme.txt
```

---

## Key Concepts

### Relative Path

A relative path starts from the current working directory.

Example:

```bash
files/readme.txt
```

### Absolute Path

An absolute path starts from the root directory (`/`) and specifies the complete location of a file.

Example:

```bash
/home/gloria/linux-command-lab/01-files-and-directories/files/data.txt
```

---

## Expected Result

```text
01-files-and-directories/
├── files/
│   ├── readme.txt
│   └── data.txt
└── info.txt
```

---

## Exercise Results

### List Files

```bash
$ ls -R
```

Paste your terminal output here after completing the exercise.

### View File Content

```bash
$ cat files/readme.txt
```

Paste the file contents here.

---

## Skills Practiced

- Linux file management
- Directory creation
- File creation
- Relative paths
- Absolute paths
- Terminal navigation
- Listing files
- Viewing file contents

---

## What I Learned

- How to create files and directories using Linux commands.
- The difference between relative and absolute paths.
- How to verify the filesystem structure.
- How to display file contents using the terminal.

---

## Bonus Challenge

Complete the entire exercise using as few commands as possible.

Example:

```bash
mkdir -p files && \
touch files/readme.txt && \
touch "$(pwd)/files/data.txt" && \
touch info.txt
```

---

## References

- `mkdir` – Create directories
- `touch` – Create empty files
- `ls` – List directory contents
- `cat` – Display file contents
- `pwd` – Print the current working directory