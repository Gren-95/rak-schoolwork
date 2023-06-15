# Lab 3: Two-Room Office

Two rooms with one switch each, joined by a cable. Everybody has to reach everybody.

![Two switches joined together, two computers on each](src/two-rooms.svg)

| Device | Port on the switch | Address |
|---|---|---|
| `FRONT-SW` | VLAN 1 | 10.30.0.2/24 |
| `BACK-SW` | VLAN 1 | 10.30.0.3/24 |
| Reception | `FRONT-SW` fa0/1 | 10.30.0.11/24 |
| Printer | `FRONT-SW` fa0/2 | 10.30.0.12/24 |
| Office | `BACK-SW` fa0/1 | 10.30.0.21/24 |
| Storage | `BACK-SW` fa0/2 | 10.30.0.22/24 |

The switches are joined from g0/1 to g0/1.

## Tasks

1. Build the network and set all the addresses.
2. Set up both switches as in [lab 2](2-first-switch-setup.md).
3. Write a description on every port in use.
4. Ping every device from Reception.
5. Find out on which port `FRONT-SW` sees the Storage computer.
6. Change the mask of Office to 255.255.255.240. Which pings stop working, and why? Change it back.
7. Unplug the cable between the switches. What still works?

## Solution

The part that is new here, on `FRONT-SW`:

```text
interface vlan 1
 ip address 10.30.0.2 255.255.255.0
 no shutdown
interface fa0/1
 description Reception
interface fa0/2
 description Printer
interface g0/1
 description Link to BACK-SW
end
show mac address-table
show interfaces description
```

`BACK-SW` is the same with its own address and names.

## Answers

- **Task 5:** on g0/1. The switch only knows that the address is somewhere behind that port. Send a ping first, or the table can be empty.
- **Task 6:** with /28, Office thinks its network is 10.30.0.16 to 10.30.0.31. Storage (.22) still works. Reception (.11), Printer (.12) and both switches (.2 and .3) do not, because Office now looks for a gateway, and it has none.
- **Task 7:** devices in the same room still reach each other.
