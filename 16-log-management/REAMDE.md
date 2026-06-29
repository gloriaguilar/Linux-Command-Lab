# 16 - Log Management

## Objective

Learn how to inspect, search, and analyze Linux log files for troubleshooting and monitoring.

---

## Prerequisites

- Linux (Ubuntu/Debian or similar)
- Terminal
- Completion of the previous modules

---

## Exercise

### Tasks

- View a log file.
- Display the last lines of a log.
- Search for specific text.
- Follow a log in real time.
- View system logs using journalctl.

---

## Commands Used

```bash
cat /var/log/syslog

less /var/log/syslog

tail /var/log/syslog

tail -f /var/log/syslog

grep "error" /var/log/syslog

journalctl

journalctl -xe
```

---

## Key Concepts

### tail

Displays the end of a file.

```bash
tail /var/log/syslog
```

---

### tail -f

Follows a log file in real time.

```bash
tail -f /var/log/syslog
```

---

### grep

Searches log entries.

```bash
grep "error" /var/log/syslog
```

---

### journalctl

Displays logs collected by systemd.

```bash
journalctl
```

---

## Expected Result

View recent log entries and identify specific messages.

---

## Exercise Results

### Display Logs

```bash
$ tail /var/log/syslog
```

2026-06-29T08:17:01.216900-05:00 SPICY CRON[18847]: (root) CMD (cd / && run-parts --report /etc/cron.hourly)
2026-06-29T08:17:30.338869-05:00 SPICY wsl-pro-service[18748]: #033[33mWARNING#033[0m Daemon: could not connect to Windows Agent: could not get address: could not read agent port file "/mnt/c/Users/glori/.ubuntupro/.address": open /mnt/c/Users/glori/.ubuntupro/.address: no such file or directory
2026-06-29T08:25:30.777361-05:00 SPICY wsl-pro-service[18748]: message repeated 8 times: [ #033[33mWARNING#033[0m Daemon: could not connect to Windows Agent: could not get address: could not read agent port file "/mnt/c/Users/glori/.ubuntupro/.address": open /mnt/c/Users/glori/.ubuntupro/.address: no such file or directory]
2026-06-29T08:25:30.777604-05:00 SPICY wsl-pro-service[18748]: #033[33mWARNING#033[0m Exiting after <nil>: check if the Windows agent is installed and running.
2026-06-29T08:25:30.785150-05:00 SPICY systemd[1]: wsl-pro.service: Deactivated successfully.
2026-06-29T08:25:30.785891-05:00 SPICY systemd[1]: wsl-pro.service: Consumed 4.657s CPU time over 31min 14.752s wall clock time, 37.6M memory peak.
2026-06-29T08:26:26.713845-05:00 SPICY chronyd[269]: Selected source 91.189.91.112 (3.ntp.ubuntu.com)
2026-06-29T08:38:01.879845-05:00 SPICY crontab[19057]: (gloria) LIST (gloria)
2026-06-29T08:38:15.433623-05:00 SPICY crontab[19060]: (gloria) BEGIN EDIT (gloria)
2026-06-29T08:38:28.172970-05:00 SPICY crontab[19060]: (gloria) END EDIT (gloria)
---

## Skills Practiced

- Reading logs
- Searching logs
- Monitoring logs
- Troubleshooting Linux systems

---

## What I Learned

- Where Linux stores logs.
- How to analyze log files.
- How to monitor logs in real time.

---

## Bonus Challenge

Search your system logs for SSH-related events.

---

## Common Interview Questions

### Why are logs important?

Logs help administrators troubleshoot problems, monitor systems, and investigate security incidents.

---

## References

- `tail`
- `less`
- `grep`
- `journalctl`