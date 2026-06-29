# 03 - Searching and Filtering

## Objective

Learn how to search for files, locate commands, and filter text using essential Linux utilities.

---

## Prerequisites

- Linux (Ubuntu/Debian or similar)
- Terminal
- Completion of the previous modules

---

## Exercise

### Tasks

- Search for a file by name using `find`.
- Search for text inside a file using `grep`.
- Locate the path of a command using `which`.
- Display information about a command using `whereis`.
- Count the number of lines, words, and characters in a file using `wc`.
- Sort the contents of a file using `sort`.
- Remove duplicate lines using `uniq`.

---

## Directory Structure

```text
03-searching-and-filtering/
├── names.txt
└── sample.txt
```

---

## Commands Used

```bash
# Find a file by name
find . -name "sample.txt"

# Search for text inside a file
grep "Juan" sample.txt

# Locate a command
which ls

# Display command information
whereis grep

# Count lines, words, and characters
wc sample.txt

# Sort file contents
sort names.txt


# Remove duplicate lines
sort names.txt | uniq


## Key Concepts

### find

Searches for files and directories.

```bash
find . -name "sample.txt"
```

### grep

Searches for matching text inside files.

```bash
grep "Linux" sample.txt
```

### which

Displays the location of an executable command.

```bash
which ls
```

### whereis

Shows the binary, source, and manual page locations for a command.

```bash
whereis grep
```

### wc

Counts lines, words, and characters.

```bash
wc sample.txt
```

### sort

Sorts the contents of a file alphabetically.

```bash
sort names.txt
```

### uniq

Removes duplicate consecutive lines.

```bash
sort names.txt | uniq
```

---

## Expected Result

```text
03-searching-and-filtering/
├── names.txt
└── sample.txt
```

Example `names.txt`:


After:

```bash
sort names.txt | uniq
```

---

## Exercise Results

### Find File

```bash
$ find . -name "sample.txt"
```

./sample.txt

### Search Text

```bash
$ grep "Linux" sample.txt
```

Hello Linux
Learning Linux commands

### Locate Command

```bash
$ which ls
```

/usr/bin/ls

### Command Information

```bash
$ whereis grep
```

grep: /usr/bin/grep /usr/share/man/man1/grep.1.gz /usr/share/info/grep.info.gz

### Count File Statistics

```bash
$ wc sample.txt
```

 2  9 54 sample.txt
 
---

## Skills Practiced

- Searching for files
- Searching inside files
- Locating executable commands
- Filtering text
- Sorting data
- Removing duplicates
- Counting file statistics

---

## What I Learned

- How to locate files in the filesystem.
- How to search for text inside files.
- The difference between `which` and `whereis`.
- How to organize and filter text using Linux commands.
- How to combine commands using pipes (`|`).

---

## Bonus Challenge

Create a file containing duplicate names and:

1. Sort the file alphabetically.
2. Remove duplicate entries.
3. Count the total number of lines.
4. Search for a specific name.
5. Combine multiple commands using pipes.

Example:

```bash
sort names.txt | uniq | wc -l
```

---

## References

- `find` – Search for files and directories
- `grep` – Search text using patterns
- `which` – Locate executable commands
- `whereis` – Locate binaries, source, and manual pages
- `wc` – Count lines, words, and characters
- `sort` – Sort text files
- `uniq` – Remove duplicate lines