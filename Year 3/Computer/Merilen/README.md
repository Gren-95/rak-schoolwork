# Server Administration: Third Year (Rakvere Ametikool)

Homework and manuals about web, mail, file and proxy servers on Linux. Most of the content is in Estonian.

## Contents

| Folder | Topic |
| --- | --- |
| [`lamp-lemp`](lamp-lemp/readme.md) | LAMP and LEMP web servers |
| [`mail-server-postfix`](mail-server-postfix/readme.md) | Mail server theory and Postfix manual |
| [`nginx-samba-squid`](nginx-samba-squid/readme.md) | Nginx, Squid proxy, Samba and backup manual |
| [`docker-on-fedora`](docker-on-fedora/readme.md) | Pictures: four ways to install Docker on Fedora |
| [`mysql-on-linux`](mysql-on-linux/readme.md) | Pictures: installing MySQL, users and remote access |
| [`joomla`](joomla/) | Joomla database export and PHP configuration |

## Structure

```text
.
├── docker-on-fedora/
│   └── readme.md
├── joomla/
│   ├── joomla_db.sql
│   └── php.ini
├── lamp-lemp/
│   └── readme.md
├── mail-server-postfix/
│   ├── img/
│   └── readme.md
├── mysql-on-linux/
│   └── readme.md
└── nginx-samba-squid/
    ├── readme.md
    └── screenshots/
```

## Topics

### LAMP and LEMP

1. Installing a LEMP server (Nginx, MariaDB, PHP)
2. Installing a LAMP server (Apache, MariaDB, PHP) and phpMyAdmin
3. Installing Drupal on LEMP with an SSL/TLS certificate
4. Importing a database
5. Database replication (overview only)
6. Load balancing (overview only)

### Mail server

- Answers to questions about MTA, MDA, MUA, SMTP, POP, IMAP and mail server security
- Installing and configuring Postfix on Ubuntu 22.04, and sending mail with s-nail

### Nginx, Samba and Squid

A step by step manual for two Ubuntu servers and one desktop:

1. Creating the virtual machines
2. Server 1: SSH, Nginx website, proxy, Samba and a backup script
3. Server 2: SSH and the backup location
4. Desktop: proxy setup and the final result
5. Network diagram

### Joomla

A database export from a Joomla site running on MariaDB (October 2023) and a `php.ini` file. The site files themselves are not included.

The login data was removed from `joomla_db.sql`: the password hash, email address, saved sessions and "remember me" key. The `efe` account is still there but cannot log in. To use it, set a new password after importing, for example with `php cli/joomla.php user:reset-password` in the site folder.

## Cheat sheets

From [Christian Lempa's cheat sheets](https://github.com/ChristianLempa/cheat-sheets), as they were in October 2023: [nginx](https://github.com/ChristianLempa/cheat-sheets/blob/3fff7a0835542f68a0ef18d364a0ad65af50ac5e/apps/nginx.md), [mariadb](https://github.com/ChristianLempa/cheat-sheets/blob/3fff7a0835542f68a0ef18d364a0ad65af50ac5e/databases/mariadb.md), [docker](https://github.com/ChristianLempa/cheat-sheets/blob/3fff7a0835542f68a0ef18d364a0ad65af50ac5e/docker/docker.md), [docker-compose](https://github.com/ChristianLempa/cheat-sheets/blob/3fff7a0835542f68a0ef18d364a0ad65af50ac5e/docker/docker-compose.md), [bind9](https://github.com/ChristianLempa/cheat-sheets/blob/3fff7a0835542f68a0ef18d364a0ad65af50ac5e/apps/bind9.md), [smtp](https://github.com/ChristianLempa/cheat-sheets/blob/3fff7a0835542f68a0ef18d364a0ad65af50ac5e/networking/smtp.md), [dns-record-mailserver](https://github.com/ChristianLempa/cheat-sheets/blob/3fff7a0835542f68a0ef18d364a0ad65af50ac5e/networking/dns-record-mailserver.md), [ssl-certs](https://github.com/ChristianLempa/cheat-sheets/blob/3fff7a0835542f68a0ef18d364a0ad65af50ac5e/misc/ssl-certs.md), [http-status-codes](https://github.com/ChristianLempa/cheat-sheets/blob/3fff7a0835542f68a0ef18d364a0ad65af50ac5e/misc/http-status-codes.md).
