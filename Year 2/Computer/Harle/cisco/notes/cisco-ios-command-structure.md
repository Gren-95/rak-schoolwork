# Cisco IOS Command Structure

## Modes

| Prompt | Mode | How to get there | For |
|---|---|---|---|
| `Switch>` | User | Log in | A quick look |
| `Switch#` | Privileged | `enable` | Showing everything, saving, restarting |
| `Switch(config)#` | Global configuration | `configure terminal` | Settings for the whole device |
| `Switch(config-if)#` | Interface | `interface fa0/1` | One port |
| `Switch(config-line)#` | Line | `line vty 0 15` | Console, Telnet and SSH |
| `Switch(config-vlan)#` | VLAN | `vlan 10` | VLAN name |

`exit` goes one step back. `end` or Ctrl+Z goes straight to `Switch#`. To run a `show` command without leaving configuration mode, put `do` in front of it.

## How to read a command

A command is made of fixed words and of values that you choose. In `ping 10.30.0.11`, the word `ping` is fixed and the address is yours.

In documentation:

| Written as | Means |
|---|---|
| **bold** | Type it exactly like this |
| *italic* | Put your own value here |
| `[ ]` | Can be left out |
| `{ a \| b }` | Pick one |

For example, **exec-timeout** *minutes* [*seconds*] can be typed as `exec-timeout 5` or `exec-timeout 5 30`.

## Undoing a setting

Put `no` in front of the same command: `no shutdown`, `no ip address`. There is no save button that asks first. Every line works as soon as Enter is pressed, but is lost at restart unless it is saved:

```text
copy running-config startup-config
```

## Help

- `?` shows everything that can be typed now.
- `in?` shows the commands that start with `in`.
- `interface ?` shows what comes next.
- `% Ambiguous command` means that the short form fits several commands. Type more letters.
- `% Incomplete command` means that something is missing at the end.
- `^` under the line points at the first wrong letter.

## Useful keys

| Key | Does |
|---|---|
| Tab | Finishes the word |
| Up and Down | Earlier commands |
| Ctrl+A, Ctrl+E | Start and end of the line |
| Ctrl+W, Ctrl+U | Delete a word, delete the line |
| Space, Enter | At `--More--`: next page, next line |
| q | At `--More--`: stop |
| Ctrl+C | Leave configuration mode |
| Ctrl+Shift+6 | Stop a ping, traceroute or name lookup |

## Filtering long output

```text
show running-config | include hostname
show running-config | begin line vty
show ip interface brief | exclude unassigned
```
