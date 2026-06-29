# 18 - Git Basics

## Objective

Learn the fundamental Git commands used to initialize repositories, track changes, manage branches, and collaborate on software projects.

---

## Prerequisites

- Linux (Ubuntu/Debian or similar)
- Terminal
- Git installed
- Completion of the previous modules

---

## Exercise

### Tasks

- Verify the installed Git version.
- Configure your Git username and email.
- Initialize a new Git repository.
- Check the repository status.
- Add files to the staging area.
- Commit changes.
- View commit history.
- Create a new branch.
- Switch between branches.
- Merge a branch into the main branch.

---

## Commands Used

```bash
# Verify Git installation
git --version

# Configure Git
git config --global user.name "Your Name"
git config --global user.email "you@example.com"

# Initialize repository
git init

# Check repository status
git status

# Add files
git add .

# Commit changes
git commit -m "Initial commit"

# View commit history
git log

# Create a branch
git branch feature-branch

# Switch branches
git switch feature-branch

# Return to main
git switch main

# Merge branch
git merge feature-branch
```

---

## Key Concepts

### git init

Creates a new Git repository.

```bash
git init
```

---

### git status

Displays the current status of the repository.

```bash
git status
```

---

### git add

Stages files for the next commit.

```bash
git add .
```

---

### git commit

Creates a snapshot of the current project.

```bash
git commit -m "Initial commit"
```

---

### git log

Displays commit history.

```bash
git log
```

---

### git branch

Lists or creates branches.

```bash
git branch feature-branch
```

---

### git switch

Changes the current branch.

```bash
git switch feature-branch
```

---

### git merge

Combines another branch into the current branch.

```bash
git merge feature-branch
```

---

## Expected Result

Example:

```bash
$ git status
```

```text
On branch main
nothing to commit, working tree clean
```

---

## Exercise Results

### Git Version

```bash
$ git --version
```

---

### Repository Status

```bash
$ git status
```

---

### Commit History

```bash
$ git log --oneline
```

---

## Skills Practiced

- Initializing repositories
- Tracking file changes
- Creating commits
- Managing branches
- Merging branches
- Viewing commit history

---

## What I Learned

- How Git tracks project history.
- The difference between the working directory, staging area, and repository.
- How branches help isolate development work.
- How to merge completed work into the main branch.

---

## Bonus Challenge

Create a new repository and:

1. Create a README.
2. Make three commits.
3. Create a branch named `feature`.
4. Modify the README.
5. Merge the branch into `main`.

---

## Common Interview Questions

### What is the difference between Git and GitHub?

- Git is a version control system.
- GitHub is a platform for hosting Git repositories and collaborating with others.

---

### What is a commit?

A commit is a snapshot of the project's changes at a specific point in time.

---

### Why use branches?

Branches allow developers to work on new features or fixes without affecting the main codebase.

---

## References

- `git`
- `git init`
- `git add`
- `git commit`
- `git status`
- `git log`
- `git branch`
- `git switch`
- `git merge`