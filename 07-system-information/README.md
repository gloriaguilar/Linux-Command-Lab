# 07 - System Information

## Objective

Learn how to retrieve essential system information such as the operating system, hostname, hardware details, memory usage, disk usage, and system uptime.

---

## Prerequisites

- Linux (Ubuntu/Debian or similar)
- Terminal
- Completion of the previous modules

---

## Exercise

### Tasks

- Display the operating system information.
- Display the system hostname.
- Check how long the system has been running.
- Display memory usage.
- Display disk usage.
- Display disk usage by directory.
- Display CPU information.
- Display kernel version.
- Display the current logged-in users.

---

## Commands Used

```bash
# Display operating system information
uname -a

# Display hostname
hostname

# Display system uptime
uptime

# Display memory usage
free -h

# Display disk usage
df -h

# Display directory sizes
du -sh *

# Display CPU information
lscpu

# Display kernel version
uname -r

# Display logged-in users
who
```

---

## Key Concepts

### uname

Displays information about the Linux kernel and operating system.

```bash
uname -a
```

Display only the kernel version:

```bash
uname -r
```

---

### hostname

Displays the computer's hostname.

```bash
hostname
```

---

### uptime

Shows how long the system has been running, the number of logged-in users, and the system load average.

```bash
uptime
```

---

### free

Displays memory usage.

```bash
free -h
```

The `-h` option displays values in a human-readable format (MB, GB).

---

### df

Displays available and used disk space.

```bash
df -h
```

---

### du

Displays the size of files and directories.

```bash
du -sh *
```

Options:

- `-s` → Summary
- `-h` → Human-readable

---

### lscpu

Displays detailed CPU information.

```bash
lscpu
```

---

### who

Displays users currently logged into the system.

```bash
who
```

---

## Expected Result

Examples:

```bash
$ uname -r
6.8.0-60-generic
```

```bash
$ hostname
linux-lab
```

```bash
$ free -h
```

```text
               total        used        free
Mem:            15Gi       3.1Gi       8.9Gi
```

```bash
$ df -h
```

```text
Filesystem      Size Used Avail Use%
/dev/sda1        60G  22G   35G  39%
```

---

## Exercise Results

### Operating System

```bash
$ uname -a
```

Linux SPICY 6.18.33.1-microsoft-standard-WSL2 #1 SMP PREEMPT_DYNAMIC Fri Jun  5 01:12:21 UTC 2026 x86_64 GNU/Linux

---

### Memory Usage

```bash
$ free -h
```

               total        used        free      shared  buff/cache   available
Mem:           7.6Gi       571Mi       7.0Gi       3.8Mi       242Mi       7.0Gi
Swap:          2.0Gi          0B       2.0Gi
---

### Disk Usage

```bash
$ df -h
```

Filesystem      Size  Used Avail Use% Mounted on
none            3.9G     0  3.9G   0% /usr/lib/modules/6.18.33.1-microsoft-standard-WSL2
none            3.9G  4.0K  3.9G   1% /mnt/wsl
drivers         930G  214G  717G  23% /usr/lib/wsl/drivers
/dev/sdd       1007G  1.6G  955G   1% /
none            3.9G  316K  3.9G   1% /mnt/wslg
none            3.9G     0  3.9G   0% /usr/lib/wsl/lib
rootfs          3.8G  2.8M  3.8G   1% /init
none            3.9G  540K  3.9G   1% /run
none            3.9G     0  3.9G   0% /run/lock
none            3.9G     0  3.9G   0% /run/shm
none            3.9G   80K  3.9G   1% /mnt/wslg/versions.txt
none            3.9G   80K  3.9G   1% /mnt/wslg/doc
C:\             930G  214G  717G  23% /mnt/c
tmpfs           3.9G     0  3.9G   0% /tmp
none            1.0M     0  1.0M   0% /run/credentials/systemd-journald.service
none            1.0M     0  1.0M   0% /run/credentials/systemd-resolved.service
none            1.0M     0  1.0M   0% /run/credentials/getty@tty1.service
tmpfs           779M   12K  779M   1% /run/user/1000
---

### CPU Information

```bash
$ lscpu
```

Architecture:                x86_64
  CPU op-mode(s):            32-bit, 64-bit
  Address sizes:             39 bits physical, 48 bits virtual
  Byte Order:                Little Endian
CPU(s):                      12
  On-line CPU(s) list:       0-11
Vendor ID:                   GenuineIntel
  Model name:                12th Gen Intel(R) Core(TM) i7-1255U
    CPU family:              6
    Model:                   154
    Thread(s) per core:      2
    Core(s) per socket:      6
    Socket(s):               1
    Stepping:                4
    BogoMIPS:                5222.39
    Flags:                   fpu vme de pse tsc msr pae mce cx8 apic sep mtrr pge mca cmov pat pse36 clflush mmx fxsr ss
                             e sse2 ss ht syscall nx pdpe1gb rdtscp lm constant_tsc rep_good nopl xtopology tsc_reliable
                              nonstop_tsc cpuid tsc_known_freq pni pclmulqdq vmx ssse3 fma cx16 pcid sse4_1 sse4_2 x2api
                             c movbe popcnt tsc_deadline_timer aes xsave avx f16c rdrand hypervisor lahf_lm abm 3dnowpre
                             fetch ssbd ibrs ibpb stibp ibrs_enhanced tpr_shadow ept vpid ept_ad fsgsbase tsc_adjust bmi
                             1 avx2 smep bmi2 erms invpcid rdseed adx smap clflushopt clwb sha_ni xsaveopt xsavec xgetbv
                             1 xsaves avx_vnni vnmi umip waitpkg gfni vaes vpclmulqdq rdpid movdiri movdir64b fsrm md_cl
                             ear serialize ibt flush_l1d arch_capabilities
Virtualization features:
  Virtualization:            VT-x
  Hypervisor vendor:         Microsoft
  Virtualization type:       full
Caches (sum of all):
  L1d:                       288 KiB (6 instances)
  L1i:                       192 KiB (6 instances)
  L2:                        7.5 MiB (6 instances)
  L3:                        12 MiB (1 instance)
NUMA:
  NUMA node(s):              1
  NUMA node0 CPU(s):         0-11
Vulnerabilities:
  Gather data sampling:      Not affected
  Ghostwrite:                Not affected
  Indirect target selection: Not affected
  Itlb multihit:             Not affected
  L1tf:                      Not affected
  Mds:                       Not affected
  Meltdown:                  Not affected
  Mmio stale data:           Not affected
  Old microcode:             Not affected
  Reg file data sampling:    Mitigation; Clear Register File
  Retbleed:                  Mitigation; Enhanced IBRS
  Spec rstack overflow:      Not affected
  Spec store bypass:         Mitigation; Speculative Store Bypass disabled via prctl
  Spectre v1:                Mitigation; usercopy/swapgs barriers and __user pointer sanitization
  Spectre v2:                Mitigation; Enhanced / Automatic IBRS; IBPB conditional; PBRSB-eIBRS SW sequence; BHI BHI_D
                             IS_S
  Srbds:                     Not affected
  Tsa:                       Not affected
  Tsx async abort:           Not affected
  Vmscape:                   Not affected
---

## Skills Practiced

- Viewing operating system information
- Checking system uptime
- Monitoring memory usage
- Monitoring disk usage
- Viewing directory sizes
- Inspecting CPU information
- Displaying kernel information
- Viewing logged-in users

---

## What I Learned

- How to inspect the current Linux system.
- How to monitor memory and disk usage.
- How to retrieve CPU and kernel information.
- How to identify system resource usage.
- Which commands are useful for troubleshooting Linux systems.

---

## Bonus Challenge

Complete the following tasks:

1. Display the Linux kernel version.
2. Check available disk space.
3. Display memory usage.
4. Identify the largest directory in your current location.
5. Display the system uptime.

Try to answer:

- How much free disk space is available?
- How much RAM is currently in use?
- How long has the system been running?

---

## Common Interview Questions

### What is the difference between `df` and `du`?

- `df` shows disk space usage for an entire filesystem.
- `du` shows the size of individual files and directories.

---

### What does `free -h` display?

It displays RAM and swap memory usage in a human-readable format.

---

### What is the Linux kernel?

The kernel is the core component of the operating system that manages hardware resources, processes, memory, and communication between software and hardware.

---

### Why use `-h` with commands like `df` and `free`?

The `-h` (human-readable) option displays values in KB, MB, or GB instead of raw bytes, making the output easier to understand.

---

## References

- `uname` – Display system information
- `hostname` – Display the system hostname
- `uptime` – Show system uptime
- `free` – Display memory usage
- `df` – Report filesystem disk space usage
- `du` – Estimate file and directory sizes
- `lscpu` – Display CPU architecture information
- `who` – Show logged-in users