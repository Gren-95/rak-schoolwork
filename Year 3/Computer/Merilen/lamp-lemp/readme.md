# LAMP ja LEMP

## 1. LEMP serveri paigaldamine (Ubuntu 20.04)

### Värskenda pakendid

```bash
sudo apt update && sudo apt upgrade
```

### Paigalda NGINX, MariaDB ja PHP

```bash
sudo apt install nginx mariadb-server php-fpm php-mysql
```

## 2. LAMP serveri paigaldamine (Ubuntu 20.04)

### Apache, MariaDB ja PHP paigaldamine

```bash
sudo apt update
sudo apt install apache2 mariadb-server php libapache2-mod-php php-mysql
```

### Paigalda PHPMyAdmin

```bash
sudo apt install phpmyadmin
```

## 3. Drupal paigaldamine LEMP serverisse koos SSL/TLS sertifikaadiga

### Lae alla Drupal

```bash
cd /tmp
wget https://www.drupal.org/download-latest/tar.gz
tar -zxvf tar.gz
sudo mv drupal-x.x.x/* /var/www/html/
```

### Seadista NGINX'i veebiserver Drupal'i jaoks

Loo ja konfigureeri Let's Encrypt sertifikaat NGINX-i jaoks.

## 4. Andmebaasi impordi LAMP serverisse ja PHPMyAdmini seadistamine

### Logi sisse MySQL serverisse

```bash
sudo mysql -u root -p
```

### Loo uus andmebaas ja kasutaja

```sql
CREATE DATABASE dbname;
CREATE USER 'username'@'localhost' IDENTIFIED BY 'password';
GRANT ALL PRIVILEGES ON dbname.* TO 'username'@'localhost';
FLUSH PRIVILEGES;
```

### Importi andmebaas

```bash
mysql -u username -p dbname < /path/to/your/database.sql
```

### Paigalda ja seadista PHPMyAdmin vastavalt juhistele

## 5. Andmebaasi replikatsiooni seadistamine

Andmebaasi replikatsiooni seadistamine hõlmab mitmeid samme, sealhulgas master-slave konfiguratsiooni seadistamist ja andmebaasi replikatsiooni käivitamist.

## 6. Load balanceri seadistamine LEMP ja LAMP serveri vahel

Load balanceri seadistamine sõltub valitud tarkvarast ja teenusepakkujast. NGINX ja HAProxy on populaarsed valikud load balanceri jaoks.

Dokumentatsioon:

- **Võrgudiagramm:** Kasuta joonistamiseks nt draw.io või sarnast tarkvara.
- **Töö käik:** Dokumenteeri käsud, probleemid ja lahendused.
- **Kuvatõmmised:** Lisa ekraanipilte olulistest sammudest ja seadetest.

Need on üldised juhised, mis aitavad sul alustada nende ülesannete täitmist. Iga samm nõuab täpsemat juhendit ja kohandamist vastavalt konkreetsele keskkonnale ja nõuetele.
