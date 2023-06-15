# Bash Scripts

Small class exercises. Run them from their own folder, because some read or write files next to them.

## Basics

- [hello.sh](basics/hello.sh): shows who is logged in, the weekday and the kernel version
- [greet-by-name.sh](basics/greet-by-name.sh): asks for a name and greets you
- [counter.sh](basics/counter.sh): counts from 0 to 10 in steps of two
- [rectangle-area.sh](basics/rectangle-area.sh): asks for two sides and calculates the area

## Arrays

- [fruits.sh](arrays/fruits.sh): ways to read an array
- [array.sh](arrays/array.sh): reads [andmed.txt](arrays/andmed.txt) into an array and saves part of it to [synnikuupaev.txt](arrays/synnikuupaev.txt)

## Files

- [count-lines.sh](files/count-lines.sh): counts the lines in a file, for example [sample-lines.txt](files/sample-lines.txt)
- [convert-images.sh](files/convert-images.sh): `1` converts JPG to PNG, `2` converts PNG to JPG (needs ImageMagick). Try it with [sample-photo.png](files/sample-photo.png)
- [clean-old-logs.sh](files/clean-old-logs.sh): deletes `.log` files older than 30 days

**Careful with `clean-old-logs.sh`:** it checks that one folder exists, but deletes from the folder you run it in, including subfolders.

## Network

- [traceroute.sh](network/traceroute.sh): traces the route to google.com and saves it to `network.text`. Saved results: [from school](network/traceroute-from-school.txt), [from home](network/traceroute-from-home.txt)
- [list-mac-addresses.sh](network/list-mac-addresses.sh): lists devices on `192.168.10.0/24` with their MAC addresses (needs nmap)

`traceroute.sh` always reports success, even when the trace fails.

## System

- [sleepkiller.sh](system/sleepkiller.sh): stops running `sleep` processes, or sends a chosen signal to a process
- [usermaker.sh](system/usermaker.sh): meant to create the users in [users.txt](system/users.txt)
- [backup-over-ssh.sh](system/backup-over-ssh.sh): packs a home folder and sends it to another computer over SSH

`usermaker.sh` calls `newuser`, but the command is `newusers`. The last line of `backup-over-ssh.sh` (`rsync`) does not work as written.
