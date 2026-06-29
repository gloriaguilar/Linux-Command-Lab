# 14 - Cron and Automation

## Objective

Learn how to automate recurring tasks in Linux using `cron`, `crontab`, and `at`.

---

## Prerequisites

- Linux (Ubuntu/Debian or similar)
- Terminal
- Completion of the previous modules

---

## Exercise

### Tasks

- View existing cron jobs.
- Edit your cron table.
- Create a cron job that runs every minute.
- Schedule a one-time task using `at`.
- List scheduled jobs.
- Remove a scheduled job.

---

## Commands Used

```bash
# Edit cron jobs
crontab -e

# List cron jobs
crontab -l

# Schedule a one-time task
at now + 5 minutes

# List at jobs
atq

# Remove an at job
atrm JOB_ID
```

---

## Key Concepts

### crontab

Manages scheduled recurring tasks.

```bash
crontab -e
```

Example:

```cron
* * * * * echo "Hello" >> ~/cron.log
```

---

### at

Schedules a command to run once.

```bash
at now + 5 minutes
```

---

## Expected Result

A scheduled cron job that executes automatically.

---

## Exercise Results

### List Cron Jobs

```bash
$ crontab -l
```

no crontab for gloria
---

## Skills Practiced

- Task scheduling
- Automation
- Cron syntax
- One-time scheduling

---

## What I Learned

- How to automate repetitive tasks.
- The difference between `cron` and `at`.

---

## Bonus Challenge

Create a cron job that writes the current date and time to a log file every minute.

---

## Common Interview Questions

### What is the difference between `cron` and `at`?

- `cron` executes recurring tasks.
- `at` executes a task only once.

---

## References

- `crontab`
- `cron`
- `at`
- `atq`
- `atrm`