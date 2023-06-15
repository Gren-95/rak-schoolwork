# Mail, Web and Network Monitoring

## Web

```text
https://www.example.com:443/shop/item?id=5#reviews
protocol  server        port path      query reviews = place on the page
```

- `GET` asks for a page, and its data is visible in the address. `POST` sends data in the body, so forms use it.
- HTTP does not remember earlier requests. Cookies are how a site knows it is still you.
- A static page is a file. A dynamic page is made by a program for each request.

## Mail

| Protocol | Job | Port | Encrypted port |
|---|---|---|---|
| SMTP | Between servers | 25 | 25 with STARTTLS |
| SMTP submission | From your program to the server | 587 with STARTTLS | 465 |
| POP3 | Downloads mail, usually to one device | 110 | 995 |
| IMAP | Mail stays on the server, for many devices | 143 | 993 |

The sending server looks up the MX record of the receiver's domain and connects to that server.

Testing your own mail server by hand:

```text
telnet mail.example.com 25
HELO test.example.com
MAIL FROM:<me@example.com>
RCPT TO:<you@example.com>
QUIT
```

If `RCPT TO` is accepted for an address in somebody else's domain without a login, the server is an open relay. Spammers will use it, so fix that right away.

## What network management includes

| Area | Question |
|---|---|
| Configuration | What do we have, and how is it set up? |
| Faults | What is broken? |
| Performance | Is it fast enough? |
| Security | Who can get in? |
| Accounting | Who uses how much? |

## What to measure

| Value | Meaning |
|---|---|
| Bandwidth | How much the link could carry |
| Throughput | How much it really carries |
| Latency | Time from one end to the other |
| Jitter | How much the latency changes. Bad for calls |
| Packet loss | Share of packets that never arrive |

Measure while everything works. Without normal values, you cannot tell what is unusual.

## SNMP

A **manager** asks questions, and an **agent** on each device answers. The **MIB** is the list of values that can be asked for, each with its own number (OID).

| Message | Who sends it | Purpose |
|---|---|---|
| Get, GetNext, GetBulk | Manager | Read one value, the next one or many |
| Set | Manager | Change a value |
| Response | Agent | Answer |
| Trap | Agent | Something happened, no reply expected |
| Inform | Agent | Something happened, asks for a reply |

Usual traps: cold start, warm start, link down, link up, authentication failure. The agent listens on UDP port 161, and the manager receives traps on UDP port 162.

| Version | Security |
|---|---|
| v1, v2c | The password (community) goes in plain text |
| v3 | User name, checking that data is unchanged, encryption |

- Use v3. If a device only has v2c, change the default `public`, allow reading only, and limit it to the monitoring server's address.
- Do not let SNMP out to the internet.

## Monitoring programs

- **Nagios**: checks if services work and sends alerts. Set up with text files and plugins.
- **Zabbix**: collects values, draws graphs and sends alerts. Set up in a web page, with templates for common devices.

Only send an alert when somebody has to do something. If there are too many, people stop reading them.

---

Source: Janek Saar, *Network services and management* (course slides), see [books](../books/readme.md). The ports for encrypted mail submission and the advice on SNMP v2c and alerts are my additions.
