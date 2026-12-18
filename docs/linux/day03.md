
# Day 03 - Linux File Permissions & Ownership

## Overview

Today, I learned how Linux manages file permissions, ownership, and special permissions.

These concepts are essential for system administration, server security, and DevOps engineering.

## 1. Linux File Permissions

Linux uses three basic permissions:

| Permission | Meaning | Value |
|---|---|---|
| Read (r) | View file contents | 4 |
| Write (w) | Modify file contents | 2 |
| Execute (x) | Execute a file | 1 |

### Permission Categories

- User (u): File owner
- Group (g): Group owner
- Others (o): All other users

### Understanding ls -l

The `ls -l` command displays file permissions and ownership information.

Example:

```bash
-rwxr-xr-x 1 acer acer 674 system-health.sh
```

- First character: File type
- Next three: Owner permissions
- Next three: Group permissions
- Last three: Others permissions

## 2. Changing Permissions with chmod

The `chmod` command changes file permissions.

### Symbolic Method

```bash
chmod u+x filename
chmod g-w filename
chmod o-r filename
chmod a+r filename
```

### Numeric Method

```bash
chmod 755 filename
chmod 640 filename
chmod 644 filename
```

Permission examples:

- 755 = rwxr-xr-x
- 644 = rw-r--r--
- 640 = rw-r-----

Numeric permission values:

- Read (r) = 4
- Write (w) = 2
- Execute (x) = 1

## 3. File Ownership

Linux provides commands to manage file ownership.

| Command | Purpose |
|---|---|
| chown | Change file owner |
| chgrp | Change group owner |
| whoami | Display current username |
| id | Display UID, GID, and groups |
| groups | Display group memberships |

### Examples

```bash
whoami
id
groups
ls -l filename
sudo chown user:group filename
chgrp group filename
```

### Understanding UID and GID

- UID: User ID
- GID: Group ID
- Primary group: Main group associated with a user
- Supplementary groups: Additional groups a user belongs to

## 4. Special Permissions

Linux provides three special permissions:

1. SUID (Set User ID)
2. SGID (Set Group ID)
3. Sticky Bit

### 4.1 SUID (Set User ID)

SUID allows an executable program to run with the effective user ID of its file owner.

- Numeric value: 4
- Symbolic command: `chmod u+s filename`
- Remove SUID: `chmod u-s filename`

Example:

```bash
ls -l /usr/bin/passwd
```

Example permission:

```text
-rwsr-xr-x
```

The `s` character in the owner's execute position indicates SUID.

The `/usr/bin/passwd` program uses SUID so ordinary users can securely change their own passwords through a program with the necessary privileges.

### 4.2 SGID (Set Group ID)

SGID has two important behaviors:

- On executable files, the process uses the file's group as its effective group ID.
- On directories, newly created files and subdirectories inherit the directory's group.

Commands:

```bash
chmod g+s directory
chmod g-s directory
```

Numeric example:

```bash
chmod 2775 directory
```

Example permission:

```text
drwxr-sr-x
```

### 4.3 Sticky Bit

The Sticky Bit is commonly used on shared directories.

It prevents ordinary users from deleting or renaming files owned by other users inside a sticky directory.

Exceptions:

- The file owner
- The directory owner
- The root user

Commands:

```bash
chmod +t directory
chmod -t directory
```

Numeric example:

```bash
chmod 1777 directory
```

Example:

```bash
ls -ld /tmp
```

Example permission:

```text
drwxrwxrwt
```

The `t` character indicates that the Sticky Bit is enabled.

## 5. Practical Exercises

During this session, I practiced:

- Inspecting Linux file permissions using `ls -l`.
- Understanding owner, group, and others permissions.
- Creating practice files and directories.
- Changing permissions using symbolic notation.
- Changing permissions using numeric notation.
- Understanding file ownership and group ownership.
- Using `chmod`, `chown`, and `chgrp`.
- Inspecting user information with `whoami`, `id`, and `groups`.
- Understanding SUID, SGID, and Sticky Bit.
- Enabling SGID on a directory.
- Observing group inheritance in an SGID directory.
- Enabling Sticky Bit on a practice directory.
- Inspecting the Sticky Bit on `/tmp`.

## 6. Key Takeaways

Linux file permissions and ownership are fundamental concepts in system administration and DevOps.

Understanding these concepts helps engineers:

- Control access to files and directories.
- Manage users and groups.
- Secure shared working environments.
- Understand privilege management.
- Reduce security risks on Linux systems.

These skills are essential when managing Linux servers, containers, and production environments.

---

**Learning Journey:** 180 Days of DevOps & DevSecOps
**Day:** 03
**Topic:** Linux File Permissions & Ownership
