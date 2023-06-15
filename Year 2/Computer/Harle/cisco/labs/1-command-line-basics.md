# Lab 1: Command Line Basics

Connect to a switch with a console cable and learn to move around without knowing the commands by heart.

![Laptop connected to a switch with a console cable](src/console.svg)

## Build

One laptop and one 2960 switch. Connect the laptop's RS-232 port to the switch's console port with a console cable, then open **Desktop > Terminal** on the laptop. The normal settings are 9600 baud, 8 data bits, no parity, 1 stop bit.

## Tasks

1. Look at the prompt. Which mode are you in?
2. Type `sh` and `?` with no space between them. Then type `show ?` with a space. What is the difference?
3. Go to privileged mode, then to configuration mode, then to the settings of port `fa0/5`. Write down the prompt each time.
4. Get back to privileged mode with one key combination.
5. Find the shortest form of `show running-config` that still works.
6. Type `shw version`. What does the switch do, and how do you stop it?
7. Set the clock to today, using only `?` to find the right order.
8. Find out the switch model, its software version and how long it has been on.
9. Show only the lines about VLAN 1 from the running configuration.

## Answers

1. `Switch>` is user mode. It can only look at a few things.
2. `sh?` lists commands that start with those letters. `show ?` lists what can come after the command.
3. `Switch#`, `Switch(config)#`, `Switch(config-if)#`.
4. Ctrl+Z.
5. `sh ru`. Only `sh r` can mean more than one thing.
6. It takes the word for a computer name and tries to look it up. Stop it with Ctrl+Shift+6, and prevent it with `no ip domain-lookup`.
7. For example `clock set 14:30:00 5 march 2025`, in privileged mode.
8. `show version`.
9. `show running-config | begin interface Vlan1`, or `show running-config | section Vlan1` where it is supported.

More on this in [command structure](../notes/cisco-ios-command-structure.md).
