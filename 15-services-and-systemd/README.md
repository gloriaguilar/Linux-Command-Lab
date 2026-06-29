# 15 - Services and Systemd

## Objective

Learn how to manage Linux services using `systemctl` and inspect logs with `journalctl`.

---

## Prerequisites

- Linux (Ubuntu/Debian or similar)
- Terminal
- Administrative privileges (`sudo`)
- Completion of the previous modules

---

## Exercise

### Tasks

- List running services.
- Check the status of a service.
- Start a service.
- Stop a service.
- Restart a service.
- Enable a service at boot.
- Disable a service.
- View service logs.

---

## Commands Used

```bash
systemctl list-units --type=service

systemctl status ssh

sudo systemctl start ssh

sudo systemctl stop ssh

sudo systemctl restart ssh

sudo systemctl enable ssh

sudo systemctl disable ssh

journalctl -u ssh
```

---

## Key Concepts

### systemctl

Controls services managed by systemd.

```bash
systemctl status ssh
```

---

### journalctl

Displays system logs.

```bash
journalctl -u ssh
```

---

## Expected Result

The selected service should be running and its status displayed successfully.

---

## Exercise Results

### Service Status

```bash
$ systemctl status ssh
```

---

## Skills Practiced

- Service management
- System startup configuration
- Viewing logs
- Troubleshooting services

---

## What I Learned

- How Linux manages services.
- How to inspect service logs.
- How to enable services at boot.

---

## Bonus Challenge

Restart the SSH service and verify its status.

---

## Common Interview Questions

### What is systemd?

systemd is the initialization system responsible for managing services and the boot process in most modern Linux distributions.

---

## References

- `systemctl`
- `journalctl`