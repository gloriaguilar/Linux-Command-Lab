# 13 - Bash Scripting

## Objective

Learn the fundamentals of Bash scripting, including variables, conditional statements, loops, user input, and functions.

---

## Prerequisites

- Linux (Ubuntu/Debian or similar)
- Terminal
- Completion of the previous modules

---

## Exercise

### Tasks

- Create your first Bash script.
- Make the script executable.
- Execute the script.
- Declare variables.
- Read user input.
- Create an `if` statement.
- Create a `case` statement.
- Create a `for` loop.
- Create a `while` loop.
- Create and call a function.

---

## Commands Used

```bash
# Create a script
touch hello.sh

# Edit the script
nano hello.sh

# Make executable
chmod +x hello.sh

# Run script
./hello.sh

# Run with Bash
bash hello.sh
```

---

## Key Concepts

### Shebang

Every Bash script should begin with:

```bash
#!/bin/bash
```

---

### Variables

```bash
NAME="Gloria"
echo $NAME
```

---

### User Input

```bash
read NAME
```

---

### Conditional

```bash
if [ "$NAME" = "Gloria" ]; then
    echo "Welcome!"
fi
```

---

### For Loop

```bash
for i in 1 2 3
do
    echo $i
done
```

---

### While Loop

```bash
COUNT=1

while [ $COUNT -le 5 ]
do
    echo $COUNT
    COUNT=$((COUNT+1))
done
```

---

### Functions

```bash
greet() {
    echo "Hello!"
}

greet
```

---

## Expected Result

```bash
$ ./hello.sh
```

```text
Hello!
```

---

## Exercise Results

### Execute Script

```bash
$ ./hello.sh
```

Hola a tooooos!
---

## Skills Practiced

- Writing Bash scripts
- Variables
- User input
- Conditional statements
- Loops
- Functions
- Script execution
- File permissions

---

## What I Learned

- How Bash scripts automate repetitive tasks.
- How to create interactive scripts.
- How to use loops and conditionals.
- How to organize code using functions.

---

## Bonus Challenge

Create a script that:

- Greets the user.
- Displays the current date.
- Shows disk usage.
- Shows memory usage.
- Displays the current logged-in user.

---

## Common Interview Questions

### What is the purpose of the shebang?

The shebang tells Linux which interpreter should execute the script.

---

### Why use `chmod +x`?

It gives the script execute permission.

---

### What is the difference between running:

```bash
./script.sh
```

and

```bash
bash script.sh
```

- `./script.sh` executes the file directly and requires execute permissions.
- `bash script.sh` runs the script using the Bash interpreter, even if it is not executable.

---

## References

- `bash`
- `chmod`
- `read`
- `if`
- `case`
- `for`
- `while`
- `functions`