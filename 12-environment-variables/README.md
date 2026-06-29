# 12 - Environment Variables

## Objective

Learn how to view, create, modify, and persist environment variables in Linux.

---

## Prerequisites

- Linux (Ubuntu/Debian or similar)
- Terminal
- Completion of the previous modules

---

## Exercise

### Tasks

- Display all environment variables.
- Display the value of `PATH`.
- Create a custom environment variable.
- Export an environment variable.
- Verify its value.
- Remove the variable.
- Make a variable persistent.

---

## Commands Used

```bash
# Display environment variables
env

# Display PATH
echo $PATH

# Create a variable
NAME="Gloria"

# Display variable
echo $NAME

# Export variable
export PROJECT="Linux Command Lab"

# Verify variable
echo $PROJECT

# Remove variable
unset PROJECT

# Edit Bash configuration
nano ~/.bashrc

# Reload configuration
source ~/.bashrc
```

---

## Key Concepts

### env

Displays all environment variables.

```bash
env
```

---

### echo

Displays the value of a variable.

```bash
echo $PATH
```

---

### export

Creates an environment variable available to child processes.

```bash
export PROJECT="Linux Command Lab"
```

---

### unset

Removes a variable.

```bash
unset PROJECT
```

---

### source

Reloads a shell configuration file.

```bash
source ~/.bashrc
```

---

## Expected Result

```bash
echo $PROJECT
```

```text
Linux Command Lab
```

---

## Exercise Results

### Display PATH

```bash
$ echo $PATH
```

/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/usr/games:/usr/local/games:/usr/lib/wsl/lib:/mnt/c/WINDOWS/system32:/mnt/c/WINDOWS:/mnt/c/WINDOWS/System32/Wbem:/mnt/c/WINDOWS/System32/WindowsPowerShell/v1.0/:/mnt/c/WINDOWS/System32/OpenSSH/:/mnt/c/Program Files/dotnet/:/mnt/c/Strawberry/c/bin:/mnt/c/Strawberry/perl/site/bin:/mnt/c/Strawberry/perl/bin:/mnt/c/Program Files/Git/cmd:/mnt/c/Program Files/Amazon/AWSCLIV2/:/mnt/c/Program Files/Amazon/SessionManagerPlugin/bin/:/mnt/c/Program Files/PuTTY/:/mnt/c/Users/glori/AppData/Local/Microsoft/WindowsApps:/mnt/c/Users/glori/AppData/Local/Programs/Microsoft VS Code/bin:/mnt/c/xampp/php:/mnt/c/Users/glori/AppData/Local/ComposerSetup/bin:/mnt/c/Users/glori/AppData/Roaming/Composer/vendor/bin
---

### Display Environment Variables

```bash
$ env
```

SHELL=/bin/bash
WSL2_GUI_APPS_ENABLED=1
WSL_DISTRO_NAME=Ubuntu
NAME=SPICY
PWD=/mnt/c/Users/glori/OneDrive/Documents/Linux-Command-Lab/12-environment-variables
LOGNAME=gloria
HOME=/home/gloria
LANG=C.UTF-8
WSL_INTEROP=/run/WSL/458_interop
LS_COLORS=rs=0:di=01;34:ln=01;36:mh=00:pi=40;33:so=01;35:do=01;35:bd=40;33;01:cd=40;33;01:or=40;31;01:mi=00:su=37;41:sg=30;43:ca=00:tw=30;42:ow=34;42:st=37;44:ex=01;32:*.tar=01;31:*.tgz=01;31:*.arc=01;31:*.arj=01;31:*.taz=01;31:*.lha=01;31:*.lz4=01;31:*.lzh=01;31:*.lzma=01;31:*.tlz=01;31:*.txz=01;31:*.tzo=01;31:*.t7z=01;31:*.zip=01;31:*.z=01;31:*.dz=01;31:*.gz=01;31:*.lrz=01;31:*.lz=01;31:*.lzo=01;31:*.xz=01;31:*.zst=01;31:*.tzst=01;31:*.bz2=01;31:*.bz=01;31:*.tbz=01;31:*.tbz2=01;31:*.tz=01;31:*.deb=01;31:*.rpm=01;31:*.jar=01;31:*.war=01;31:*.ear=01;31:*.sar=01;31:*.rar=01;31:*.alz=01;31:*.ace=01;31:*.zoo=01;31:*.cpio=01;31:*.7z=01;31:*.rz=01;31:*.cab=01;31:*.wim=01;31:*.swm=01;31:*.dwm=01;31:*.esd=01;31:*.avif=01;35:*.jpg=01;35:*.jpeg=01;35:*.mjpg=01;35:*.mjpeg=01;35:*.gif=01;35:*.bmp=01;35:*.pbm=01;35:*.pgm=01;35:*.ppm=01;35:*.tga=01;35:*.xbm=01;35:*.xpm=01;35:*.tif=01;35:*.tiff=01;35:*.png=01;35:*.svg=01;35:*.svgz=01;35:*.mng=01;35:*.pcx=01;35:*.mov=01;35:*.mpg=01;35:*.mpeg=01;35:*.m2v=01;35:*.mkv=01;35:*.webm=01;35:*.webp=01;35:*.ogm=01;35:*.mp4=01;35:*.m4v=01;35:*.mp4v=01;35:*.vob=01;35:*.qt=01;35:*.nuv=01;35:*.wmv=01;35:*.asf=01;35:*.rm=01;35:*.rmvb=01;35:*.flc=01;35:*.avi=01;35:*.fli=01;35:*.flv=01;35:*.gl=01;35:*.dl=01;35:*.xcf=01;35:*.xwd=01;35:*.yuv=01;35:*.cgm=01;35:*.emf=01;35:*.ogv=01;35:*.ogx=01;35:*.aac=00;36:*.au=00;36:*.flac=00;36:*.m4a=00;36:*.mid=00;36:*.midi=00;36:*.mka=00;36:*.mp3=00;36:*.mpc=00;36:*.ogg=00;36:*.ra=00;36:*.wav=00;36:*.oga=00;36:*.opus=00;36:*.spx=00;36:*.xspf=00;36:*~=00;90:*#=00;90:*.bak=00;90:*.old=00;90:*.orig=00;90:*.part=00;90:*.rej=00;90:*.swp=00;90:*.tmp=00;90:*.dpkg-dist=00;90:*.dpkg-old=00;90:*.ucf-dist=00;90:*.ucf-new=00;90:*.ucf-old=00;90:*.rpmnew=00;90:*.rpmorig=00;90:*.rpmsave=00;90:
WAYLAND_DISPLAY=wayland-0
LESSCLOSE=/usr/bin/lesspipe %s %s
TERM=xterm-256color
LESSOPEN=| /usr/bin/lesspipe %s
USER=gloria
DISPLAY=:0
SHLVL=1
XDG_RUNTIME_DIR=/run/user/1000
WSLENV=
PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/usr/games:/usr/local/games:/usr/lib/wsl/lib:/mnt/c/WINDOWS/system32:/mnt/c/WINDOWS:/mnt/c/WINDOWS/System32/Wbem:/mnt/c/WINDOWS/System32/WindowsPowerShell/v1.0/:/mnt/c/WINDOWS/System32/OpenSSH/:/mnt/c/Program Files/dotnet/:/mnt/c/Strawberry/c/bin:/mnt/c/Strawberry/perl/site/bin:/mnt/c/Strawberry/perl/bin:/mnt/c/Program Files/Git/cmd:/mnt/c/Program Files/Amazon/AWSCLIV2/:/mnt/c/Program Files/Amazon/SessionManagerPlugin/bin/:/mnt/c/Program Files/PuTTY/:/mnt/c/Users/glori/AppData/Local/Microsoft/WindowsApps:/mnt/c/Users/glori/AppData/Local/Programs/Microsoft VS Code/bin:/mnt/c/xampp/php:/mnt/c/Users/glori/AppData/Local/ComposerSetup/bin:/mnt/c/Users/glori/AppData/Roaming/Composer/vendor/bin
DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/1000/bus
HOSTTYPE=x86_64
PULSE_SERVER=unix:/mnt/wslg/PulseServer
OLDPWD=/mnt/c/Users/glori/OneDrive/Documents/Linux-Command-Lab
_=/usr/bin/env
---

## Skills Practiced

- Viewing environment variables
- Creating variables
- Exporting variables
- Removing variables
- Persisting variables
- Understanding PATH

---

## What I Learned

- The difference between shell variables and environment variables.
- How environment variables affect Linux commands.
- How to permanently configure variables.

---

## Bonus Challenge

Create an environment variable named `LAB_HOME` that points to your Linux Command Lab repository and make it persistent.

---

## Common Interview Questions

### What is the PATH variable?

`PATH` is an environment variable containing the directories where Linux searches for executable commands.

---

### What is the difference between a shell variable and an environment variable?

- Shell variables exist only in the current shell.
- Environment variables are inherited by child processes.

---

## References

- `env`
- `export`
- `unset`
- `echo`
- `source`