# 06 - Process Management

## Objective

Learn how to monitor, manage, and control running processes in Linux using essential process management commands.

---

## Prerequisites

- Linux (Ubuntu/Debian or similar)
- Terminal
- Completion of the previous modules

---

## Exercise

### Tasks

- View running processes.
- Display processes in real time.
- Find a process by name.
- Start a background process.
- Terminate a process by PID.
- Terminate a process by name.
- Display background jobs.
- Move jobs between the background and foreground.

---

## Commands Used

```bash
# Display running processes
ps

# Display detailed process information
ps -ef

# Display processes in real time
top

# Find a process
ps -ef | grep bash

# Display process ID
pgrep bash

# Kill a process by PID
kill PID

# Force kill a process
kill -9 PID

# Kill a process by name
killall process_name

# Start a background job
sleep 300 &

# Display background jobs
jobs

# Bring a job to the foreground
fg

# Send a job to the background
bg
```

---

## Key Concepts

### ps

Displays information about currently running processes.

```bash
ps
```

For more detailed information:

```bash
ps -ef
```

---

### top

Displays running processes in real time, including CPU and memory usage.

```bash
top
```

Press `q` to quit.

---

### grep

Searches for a specific process.

```bash
ps -ef | grep bash
```

---

### pgrep

Returns the Process ID (PID) of matching processes.

```bash
pgrep bash
```

---

### kill

Terminates a process using its Process ID.

```bash
kill 1234
```

Force termination:

```bash
kill -9 1234
```

---

### killall

Terminates all processes with the specified name.

```bash
killall firefox
```

---

### jobs

Lists background jobs started from the current terminal session.

```bash
jobs
```

---

### bg

Resumes a suspended job in the background.

```bash
bg
```

---

### fg

Brings a background job to the foreground.

```bash
fg
```

---

## Expected Result

Example:

```text
PID TTY          TIME CMD
3251 pts/0    00:00:00 bash
4210 pts/0    00:00:00 sleep
```

Background job:

```text
[1]+ Running sleep 300 &
```

---

## Exercise Results

### Running Processes

```bash
$ ps -ef
```

Paste your terminal output here.

---

### Running Background Jobs

```bash
$ jobs
```

Paste your terminal output here.

---

### Process Search

```bash
$ pgrep bash
```

Paste your terminal output here.

---

## Skills Practiced

- Viewing running processes
- Monitoring CPU and memory usage
- Searching for processes
- Understanding Process IDs (PID)
- Managing foreground and background jobs
- Terminating processes safely
- Force terminating processes when necessary

---

## What I Learned

- How Linux manages running processes.
- The purpose of a Process ID (PID).
- How to monitor system activity.
- How to safely terminate processes.
- The difference between foreground and background jobs.

---

## Bonus Challenge

Complete the following tasks:

1. Start a process that sleeps for 5 minutes.

```bash
sleep 300 &
```

2. Find its PID.

3. Verify that it is running.

4. Terminate it using its PID.

5. Verify that the process no longer exists.

---

## References

- `ps` – Display running processes
- `top` – Real-time process monitor
- `grep` – Search process output
- `pgrep` – Find process IDs
- `kill` – Terminate a process
- `killall` – Terminate processes by name
- `jobs` – Display background jobs
- `bg` – Resume a background job
- `fg` – Bring a job to the foreground

## Common Interview Questions

**What is the difference between `kill` and `kill -9`?**

- `kill` sends the `SIGTERM` signal, allowing the process to shut down gracefully.
- `kill -9` sends the `SIGKILL` signal, forcing the process to terminate immediately without cleanup.

**What is a PID?**

A Process ID (PID) is a unique number assigned by the operating system to every running process.

**What is the difference between `ps` and `top`?**

- `ps` displays a snapshot of running processes.
- `top` provides a real-time, continuously updating view of system processes and resource usage.