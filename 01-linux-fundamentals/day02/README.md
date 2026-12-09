# Day 02 - Linux Filesystem Fundamentals

## Learning Objectives

- Understand the Linux filesystem hierarchy.
- Navigate directories using Linux commands.
- Create and manage files and directories.
- Copy, move, rename and delete files.
- Understand Linux command-line operators.

## 1. Filesystem Navigation

| Command | Description |
|---|---|
| `pwd` | Display current directory |
| `ls` | List files and directories |
| `ls -la` | List all files with details |
| `cd directory` | Change directory |
| `cd ..` | Move to parent directory |
| `cd ~` | Move to home directory |
| `cd /` | Move to root directory |
| `cd -` | Return to previous directory |

## 2. File and Directory Operations

| Command | Description |
|---|---|
| `mkdir day02` | Create a directory |
| `touch notes.txt` | Create an empty file |
| `echo "Hello" > notes.txt` | Write or overwrite file content |
| `echo "Hello" >> notes.txt` | Append content to a file |
| `cat notes.txt` | Display file content |
| `cp notes.txt backup.txt` | Copy a file |
| `mv old.txt new.txt` | Rename a file |
| `mv backup.txt day02/` | Move a file |
| `rm notes.txt` | Delete a file |
| `rmdir day02` | Delete an empty directory |

## 3. Important Concepts

### Absolute Path
A complete path starting from the root directory `/`.

Example:
`/home/acer/devops-workspace/devops-180-days`

### Relative Path
A path specified relative to the current working directory.

### Redirection Operators

- `>` overwrites existing file content.
- `>>` appends content without removing existing content.

### Linux Case Sensitivity

Linux distinguishes between uppercase and lowercase letters.
For example, `notes.txt` and `Notes.txt` are different filenames.

## 4. Practical Exercises

- Explored the Linux root directory.
- Navigated between home, parent and root directories.
- Created directories and text files.
- Wrote and appended text to files.
- Copied and renamed files.
- Moved files between directories.
- Deleted files and empty directories.

## 5. Lessons Learned

- Always verify the current directory using `pwd`.
- Check filenames and paths before executing commands.
- Understand the difference between `>` and `>>`.
- Be careful when using `rm` because deleted files do not normally go to a recycle bin.
- Verify command results using `ls` and `cat`.

## Day 02 Status

Completed - Linux Filesystem Fundamentals.

**DevOps 180 Days Challenge**
