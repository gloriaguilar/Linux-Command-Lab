# 02 - Viewing and Editing Files

## Objective

Learn how to inspect, read, and edit files using common Linux command-line tools.

---

## Prerequisites

- Linux (Ubuntu/Debian or similar)
- Terminal
- Completion of the **01 - Files and Directories** module

---

## Exercise

### Tasks

- Create a file named `notes.txt`.
- Add text to the file using `echo`.
- Display the entire file using `cat`.
- View the beginning of the file using `head`.
- View the end of the file using `tail`.
- Open and edit the file using `nano`.
- Browse the file using `less`.

---

## Directory Structure

```text
02-viewing-and-editing-files/
└── notes.txt
```

---

## Commands Used

```bash
# Create a file
touch notes.txt

# Add content
echo "Linux is awesome!" > notes.txt
echo "Learning Linux commands." >> notes.txt

# Display the file
cat notes.txt

# Display the first lines
head notes.txt

# Display the last lines
tail notes.txt

# Edit the file
nano notes.txt

# View the file page by page
less notes.txt
```

---

## Key Concepts

### cat

Displays the entire contents of a file.

```bash
cat notes.txt
```

### head

Displays the first 10 lines of a file by default.

```bash
head notes.txt
```

### tail

Displays the last 10 lines of a file by default.

```bash
tail notes.txt
```

### nano

A simple terminal-based text editor.

```bash
nano notes.txt
```

### less

Allows you to scroll through a file without loading it completely into memory.

```bash
less notes.txt
```

---

## Expected Result

```text
02-viewing-and-editing-files/
└── notes.txt
```

Example content:

```text
Linux is awesome!
Learning Linux commands.
```

---

## Exercise Results

### Display File

```bash
$ cat notes.txt
```

Paste your terminal output here.

### First Lines

```bash
$ head notes.txt
```

Paste your terminal output here.

### Last Lines

```bash
$ tail notes.txt
```

Paste your terminal output here.

---

## Skills Practiced

- Creating text files
- Writing to files
- Appending text
- Reading files
- Editing files
- Navigating large files
- Terminal text editors

---

## What I Learned

- How to create and modify text files.
- The difference between viewing and editing a file.
- When to use `cat`, `head`, `tail`, `less`, and `nano`.
- Basic file manipulation from the Linux terminal.

---

## Bonus Challenge

Create a file with at least 20 lines and:

- Display only the first 5 lines.
- Display only the last 5 lines.
- Open it with `less` and navigate through the file.
- Edit one line using `nano`.

---

## References

- `cat` – Display file contents
- `head` – Show the beginning of a file
- `tail` – Show the end of a file
- `nano` – Terminal text editor
- `less` – File viewer
- `echo` – Write text to a file