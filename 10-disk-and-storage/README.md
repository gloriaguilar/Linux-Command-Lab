# 10 - Disk and Storage

## Objective

Learn how to inspect disks, partitions, filesystems, and storage usage using common Linux storage management commands.

---

## Prerequisites

- Linux (Ubuntu/Debian or similar)
- Terminal
- Completion of the previous modules

---

## Exercise

### Tasks

- Display disk usage.
- Display directory sizes.
- List available block devices.
- Display mounted filesystems.
- View disk partitions.
- Mount a filesystem (optional).
- Unmount a filesystem (optional).

---

## Commands Used

```bash
# Display disk usage
df -h

# Display directory sizes
du -sh *

# List block devices
lsblk

# Display mounted filesystems
mount

# Display partition table
sudo fdisk -l

# Mount a filesystem
sudo mount /dev/sdb1 /mnt

# Unmount a filesystem
sudo umount /mnt
```

---

## Key Concepts

### df

Displays disk space usage for mounted filesystems.

```bash
df -h
```

---

### du

Displays the size of files and directories.

```bash
du -sh *
```

---

### lsblk

Lists all available block devices.

```bash
lsblk
```

Example:

```text
NAME   SIZE TYPE MOUNTPOINT
sda    100G disk
├─sda1  99G part /
└─sda2   1G part
```

---

### mount

Displays mounted filesystems or mounts a new filesystem.

```bash
mount
```

Mount a device:

```bash
sudo mount /dev/sdb1 /mnt
```

---

### umount

Unmounts a mounted filesystem.

```bash
sudo umount /mnt
```

---

### fdisk

Displays disk partition information.

```bash
sudo fdisk -l
```

---

## Expected Result

Example:

```bash
$ df -h
```

```text
Filesystem      Size Used Avail Use%
/dev/sda1        60G  22G   35G 39%
```

Example:

```bash
$ lsblk
```

```text
NAME   SIZE TYPE MOUNTPOINT
sda    60G  disk
└─sda1 60G  part /
```

---

## Exercise Results

### Disk Usage

```bash
$ df -h
```

Filesystem      Size  Used Avail Use% Mounted on
none            3.9G     0  3.9G   0% /usr/lib/modules/6.18.33.1-microsoft-standard-WSL2
none            3.9G  4.0K  3.9G   1% /mnt/wsl
drivers         930G  214G  716G  23% /usr/lib/wsl/drivers
/dev/sdd       1007G  1.6G  955G   1% /
none            3.9G  316K  3.9G   1% /mnt/wslg
none            3.9G     0  3.9G   0% /usr/lib/wsl/lib
rootfs          3.8G  2.8M  3.8G   1% /init
none            3.9G  540K  3.9G   1% /run
none            3.9G     0  3.9G   0% /run/lock
none            3.9G     0  3.9G   0% /run/shm
none            3.9G   80K  3.9G   1% /mnt/wslg/versions.txt
none            3.9G   80K  3.9G   1% /mnt/wslg/doc
C:\             930G  214G  716G  23% /mnt/c
tmpfs           3.9G     0  3.9G   0% /tmp
none            1.0M     0  1.0M   0% /run/credentials/systemd-journald.service
none            1.0M     0  1.0M   0% /run/credentials/systemd-resolved.service
none            1.0M     0  1.0M   0% /run/credentials/getty@tty1.service
tmpfs           779M   12K  779M   1% /run/user/1000
---

### Directory Sizes

```bash
$ du -sh *
```

12K     README.md
---

### Block Devices

```bash
$ lsblk
```

NAME MAJ:MIN RM   SIZE RO TYPE MOUNTPOINTS
sda    8:0    0 356.9M  1 disk
sdb    8:16   0 159.5M  1 disk
sdc    8:32   0     2G  0 disk [SWAP]
sdd    8:48   0     1T  0 disk /mnt/wslg/distro
---

### Mounted Filesystems

```bash
$ mount
```

none on /usr/lib/modules/6.18.33.1-microsoft-standard-WSL2 type overlay (rw,nosuid,nodev,noatime,lowerdir=/modules,upperdir=/lib/modules/6.18.33.1-microsoft-standard-WSL2/rw/upper,workdir=/lib/modules/6.18.33.1-microsoft-standard-WSL2/rw/work,uuid=on)
none on /mnt/wsl type tmpfs (rw,relatime)
drivers on /usr/lib/wsl/drivers type 9p (ro,nosuid,nodev,noatime,aname=drivers;fmask=222;dmask=222,cache=0x5,access=client,msize=65536,trans=fd,rfd=8,wfd=8)
/dev/sdd on / type ext4 (rw,relatime,discard,errors=remount-ro,data=ordered)
none on /mnt/wslg type tmpfs (rw,relatime)
/dev/sdd on /mnt/wslg/distro type ext4 (ro,relatime,discard,errors=remount-ro,data=ordered)
none on /usr/lib/wsl/lib type overlay (rw,nosuid,nodev,noatime,lowerdir=/gpu_lib_packaged:/gpu_lib_inbox,upperdir=/gpu_lib/rw/upper,workdir=/gpu_lib/rw/work,uuid=on)
rootfs on /init type rootfs (ro,size=3979972k,nr_inodes=994993)
none on /dev type devtmpfs (rw,nosuid,relatime,size=3979972k,nr_inodes=994993,mode=755)
sysfs on /sys type sysfs (rw,nosuid,nodev,noexec,noatime)
proc on /proc type proc (rw,nosuid,nodev,noexec,noatime)
devpts on /dev/pts type devpts (rw,nosuid,noexec,noatime,gid=5,mode=620,ptmxmode=000)
none on /run type tmpfs (rw,nosuid,nodev,mode=755)
none on /run/lock type tmpfs (rw,nosuid,nodev,noexec,noatime)
none on /run/shm type tmpfs (rw,nosuid,nodev,noatime)
none on /dev/shm type tmpfs (rw,nosuid,nodev,noatime)
none on /run/user type tmpfs (rw,nosuid,nodev,noexec,noatime,mode=755)
binfmt_misc on /proc/sys/fs/binfmt_misc type binfmt_misc (rw,relatime)
cgroup2 on /sys/fs/cgroup type cgroup2 (rw,nosuid,nodev,noexec,relatime,nsdelegate)
none on /mnt/wslg/versions.txt type overlay (rw,relatime,lowerdir=/systemvhd,upperdir=/system/rw/upper,workdir=/system/rw/work,uuid=on)
none on /mnt/wslg/doc type overlay (rw,relatime,lowerdir=/systemvhd,upperdir=/system/rw/upper,workdir=/system/rw/work,uuid=on)
none on /tmp/.X11-unix type tmpfs (ro,relatime)
C:\ on /mnt/c type 9p (rw,noatime,aname=drvfs;path=C:\;uid=0;gid=0;symlinkroot=/mnt/,cache=0x5,access=client,msize=65536,trans=fd,rfd=6,wfd=6)
none on /run/user type tmpfs (rw,relatime)
hugetlbfs on /dev/hugepages type hugetlbfs (rw,nosuid,nodev,relatime,pagesize=2M)
mqueue on /dev/mqueue type mqueue (rw,nosuid,nodev,noexec,relatime)
debugfs on /sys/kernel/debug type debugfs (rw,nosuid,nodev,noexec,relatime)
tracefs on /sys/kernel/tracing type tracefs (rw,nosuid,nodev,noexec,relatime)
tmpfs on /tmp type tmpfs (rw,nosuid,nodev,nr_inodes=1048576)
none on /run/credentials/systemd-journald.service type tmpfs (ro,nosuid,nodev,noexec,relatime,nosymfollow,size=1024k,nr_inodes=1024,mode=700,noswap)
configfs on /sys/kernel/config type configfs (rw,nosuid,nodev,noexec,relatime)
fusectl on /sys/fs/fuse/connections type fusectl (rw,nosuid,nodev,noexec,relatime)
none on /run/credentials/systemd-resolved.service type tmpfs (ro,nosuid,nodev,noexec,relatime,nosymfollow,size=1024k,nr_inodes=1024,mode=700,noswap)
none on /tmp/.X11-unix type tmpfs (ro,relatime)
none on /run/credentials/getty@tty1.service type tmpfs (ro,nosuid,nodev,noexec,relatime,nosymfollow,size=1024k,nr_inodes=1024,mode=700,noswap)
tmpfs on /run/user/1000 type tmpfs (rw,nosuid,nodev,relatime,size=797144k,nr_inodes=199286,mode=700,uid=1000,gid=1000)
tmpfs on /mnt/wslg/run/user/1000 type tmpfs (rw,nosuid,nodev,relatime,size=797144k,nr_inodes=199286,mode=700,uid=1000,gid=1000)
---

## Skills Practiced

- Monitoring disk usage
- Inspecting partitions
- Viewing mounted filesystems
- Understanding storage devices
- Mounting and unmounting filesystems
- Analyzing directory sizes

---

## What I Learned

- How Linux organizes storage devices.
- The difference between disks and partitions.
- How mounted filesystems work.
- How to monitor available disk space.
- How to identify storage devices using Linux commands.

---

## Bonus Challenge

1. Display all block devices.
2. Identify the root partition.
3. Display available disk space.
4. Find the largest directory in your home folder.
5. Identify where your filesystem is mounted.

---

## Common Interview Questions

### What is the difference between `df` and `du`?

- `df` reports filesystem disk usage.
- `du` reports the size of files and directories.

---

### What does `lsblk` display?

It displays block devices such as hard drives, SSDs, USB drives, and their partitions.

---

### What is a mount point?

A mount point is a directory where a filesystem is attached and made accessible.

---

### What is the purpose of `fdisk`?

`fdisk` is used to inspect and manage disk partitions.

---

## References

- `df`
- `du`
- `lsblk`
- `mount`
- `umount`
- `fdisk`