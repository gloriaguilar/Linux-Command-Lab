# 05 - Users and Groups

## Objective

Learn how to manage Linux users and groups, assign permissions, and inspect user information using common administrative commands.

---

## Prerequisites

- Linux (Ubuntu/Debian or similar)
- Terminal
- Administrative privileges (`sudo`)
- Completion of the previous modules

---

## Exercise

### Tasks

- Display the current user.
- Display the current user's ID and groups.
- Create a new user.
- Set a password for the new user.
- Create a new group.
- Add the user to the group.
- Verify the user's group membership.
- Switch to the new user.
- Display information about the logged-in user.

---

## Commands Used

```bash
# Display the current user
whoami

# Display user and group information
id

# Create a new user
sudo useradd -m developer

# Set a password
sudo passwd developer

# Create a new group
sudo groupadd developers

# Add user to a group
sudo usermod -aG developers developer

# Verify user's groups
groups developer

# Switch user
su - developer

# Display current user
whoami

# Display current user's ID
id
```

---

## Key Concepts

### whoami

Displays the username of the currently logged-in user.

```bash
whoami
```

---

### id

Displays the user's UID (User ID), GID (Group ID), and group memberships.

```bash
id
```

Example:

```text
uid=1000(gloria) gid=1000(gloria) groups=1000(gloria),27(sudo)
```

---

### useradd

Creates a new user account.

```bash
sudo useradd -m developer
```

The `-m` option creates the user's home directory automatically.

---

### passwd

Sets or changes a user's password.

```bash
sudo passwd developer
```

---

### groupadd

Creates a new group.

```bash
sudo groupadd developers
```

---

### usermod

Modifies an existing user account.

```bash
sudo usermod -aG developers developer
```

Options:

- `-a` → Append to existing groups.
- `-G` → Specify supplementary groups.

---

### groups

Displays the groups a user belongs to.

```bash
groups developer
```

---

### su

Switches to another user account.

```bash
su - developer
```

The `-` loads the user's login environment.

---

## Expected Result

Example:

```text
developer
uid=1001(developer)
groups=1001(developer),1002(developers)
```

---

## Exercise Results

### Current User

```bash
$ whoami
```

gloria
---

### User Information

```bash
$ id
```

uid=1000(gloria) gid=1000(gloria) groups=1000(gloria),4(adm),24(cdrom),27(sudo),30(dip),46(plugdev),100(users)

---

### User Groups

```bash
$ groups gloria
```

gloria : gloria adm cdrom sudo dip plugdev users

---

## Skills Practiced

- Creating users
- Creating groups
- Managing passwords
- Assigning users to groups
- Switching between users
- Viewing user information
- Understanding UID and GID
- Linux user administration

---

## What I Learned

- How Linux manages users and groups.
- The difference between users and groups.
- How to create user accounts.
- How to assign users to groups.
- How to inspect user information.
- Why groups are important for permission management.

---

## Bonus Challenge

Complete the following tasks:

1. Create two users:
   - `developer`
   - `tester`

2. Create a group named:

```text
project-team
```

3. Add both users to the group.

4. Verify that both users belong to the group.

5. Switch to each user and confirm the changes.

---

## References

- `whoami` – Display the current username
- `id` – Display user and group IDs
- `useradd` – Create a new user
- `usermod` – Modify a user account
- `passwd` – Set or change passwords
- `groupadd` – Create a new group
- `groups` – Display group membership
- `su` – Switch user

> **Note:** All exercises were performed in a Linux virtual machine using a non-production environment to safely practice system administration tasks.