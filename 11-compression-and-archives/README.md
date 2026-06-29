# 11 - Compression and Archives

## Objective

Learn how to compress, extract, and archive files using common Linux utilities.

---

## Prerequisites

- Linux (Ubuntu/Debian or similar)
- Terminal
- Completion of the previous modules

---

## Exercise

### Tasks

- Create a compressed archive using `tar`.
- Extract a compressed archive.
- Compress a file using `gzip`.
- Decompress a file using `gunzip`.
- Create a ZIP archive.
- Extract a ZIP archive.
- List the contents of an archive.

---

## Commands Used

```bash
# Create a tar archive
tar -cvf archive.tar files/

# Extract a tar archive
tar -xvf archive.tar

# Create a compressed tar archive
tar -czvf archive.tar.gz files/

# Extract a compressed tar archive
tar -xzvf archive.tar.gz

# Compress a file
gzip notes.txt

# Decompress a file
gunzip notes.txt.gz

# Create a ZIP archive
zip archive.zip notes.txt

# Extract a ZIP archive
unzip archive.zip

# List archive contents
tar -tvf archive.tar
```

---

## Key Concepts

### tar

Creates and extracts archive files.

```bash
tar -cvf archive.tar files/
```

---

### gzip

Compresses files.

```bash
gzip notes.txt
```

---

### gunzip

Decompresses `.gz` files.

```bash
gunzip notes.txt.gz
```

---

### zip

Creates ZIP archives.

```bash
zip archive.zip notes.txt
```

---

### unzip

Extracts ZIP archives.

```bash
unzip archive.zip
```

---

## Expected Result

```text
archive.tar
archive.tar.gz
archive.zip
```

---

## Exercise Results

### Create Archive

```bash
$ tar -czvf archive.tar.gz files/
```

files/
files/file1.txt

---

### Extract Archive

```bash
$ tar -xzvf archive.tar.gz
```

gloria@SPICY:/mnt/c/Users/glori/OneDrive/Documents/Linux-Command-Lab/11-compression-and-archives$  tar -xzvf archive.tar.gz
files/
files/file1.txt
---

## Skills Practiced

- Creating archives
- Compressing files
- Extracting archives
- Managing backups
- Working with ZIP and TAR files

---

## What I Learned

- The difference between archiving and compression.
- When to use TAR, GZIP, and ZIP.
- How to back up files efficiently.

---

## Bonus Challenge

Create a compressed backup of your entire Linux Command Lab repository and extract it into another directory.

---

## Common Interview Questions

### What is the difference between `tar` and `gzip`?

- `tar` groups multiple files into a single archive.
- `gzip` compresses a file but does not archive multiple files.

---

## References

- `tar`
- `gzip`
- `gunzip`
- `zip`
- `unzip`