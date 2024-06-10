# Final Exam Project: IT Supplies Inventory for Jeld-Wen

Final project (eksamitöö) by Efe Marko Güldere, IT21, Rakvere Ametikool, 2024.

Estonian title: *IT tarvikute laoseisu arvestuse lahenduse loomine Jeld-Wen AS-ile*

The IT department of Jeld-Wen Eesti did not know how many printer supplies it had, or when and where they went. This project built a web system that tracks the stock and helps to order more from the supplier.

## Contents

| File or folder | What it is |
| --- | --- |
| [`thesis/thesis.pdf`](thesis/thesis.pdf) | The submitted work, 41 pages, in Estonian |
| [`thesis/school-template.pdf`](thesis/school-template.pdf) | The school's template for the document |
| [`defence/slides.pdf`](defence/slides.pdf) | Final slides. Slides 16 to 20 are extra material for questions. |
| [`defence/speech.pdf`](defence/speech.pdf) | Speech, with a part for each slide |
| [`diagrams`](diagrams) | System, database and address diagrams |
| [`scripts`](scripts) | Docker files and the email script |
| [`photos`](photos) | Shelves, devices and whiteboard plans |

## How it works

1. Each shelf and product has a label with a QR code.
2. A worker scans the codes at a touchscreen computer on the wall next to the shelves and enters how many items were taken or added.
3. The system saves the change and shows the current stock.
4. An IT intern checks the numbers and runs a script that emails the supplier a list of products that have reached their minimum.

![Diagram of the whole system](diagrams/system-diagram.png)

| Part | Technology |
| --- | --- |
| Web pages | PHP, HTML, CSS, JavaScript |
| Database | MariaDB, managed with phpMyAdmin |
| Server | Docker on Ubuntu Server 20.04, running in Proxmox |
| Backups | Daily Bash script with cron and rsync to TrueNAS |
| Source code | Private GitHub repository |

### Shelf addresses

Every place has a 10-digit address: department, area, cabinet, shelf and box, two digits each.

![Parts of a shelf address](diagrams/address-system.png)

### Database

![Database tables and their links](diagrams/database-schema.png)

## Scripts

| File | What it does |
| --- | --- |
| [`compose.yml`](scripts/compose.yml) | Starts the web server, MariaDB and phpMyAdmin |
| [`dockerfile`](scripts/dockerfile) | Web server image with PHP 8.0 and Apache |
| [`mail.php`](scripts/mail.php) | Emails the supplier the products that have run low |

These are examples and do not run on their own. The web pages (`inventory`) and database files (`sql_scripts`) are not in this folder. The passwords come from environment variables and are not saved here.

## Photos

- `shelves`: the printer supplies from February to March 2024, named by date
- `devices`: the [wall computer](photos/devices/client-computer.jpg) and the QR scanner from the [front](photos/devices/qr-scanner-front.jpg) and [back](photos/devices/qr-scanner-back.jpg)
- `whiteboard`: early plans of the [database](photos/whiteboard/2024-01-25-database-plan.jpg) and the [interface](photos/whiteboard/2024-02-14-interface-plan.jpg)

## Structure

```text
.
├── defence/
├── diagrams/
├── photos/
│   ├── devices/
│   ├── shelves/
│   └── whiteboard/
├── scripts/
└── thesis/
```
