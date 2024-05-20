# Ülesanne

## Vasta järgmistele küsimustele

### What are the following: MTA, MDA, MUA?

    MTA - Mail Transfer Agent:
        The MTA is responsible for routing and transferring emails between servers. It works behind the scenes to deliver emails from the sender's server to the recipient's server. Examples of MTAs include Postfix, Sendmail, and Microsoft Exchange.

    MDA - Mail Delivery Agent:
        The MDA is responsible for storing incoming emails in the recipient's mailbox. Once the MTA delivers the email to the recipient's server, the MDA takes over and places the email in the appropriate mailbox. Examples of MDAs include Dovecot, Courier, and Cyrus.

    MUA - Mail User Agent:
        The MUA is the interface used by the email recipient to read, compose, and manage emails. It's essentially the email client that users interact with to send and receive emails. Examples of MUAs include Outlook, Thunderbird, Gmail's web interface, and Apple Mail.

    In summary, the MTA handles the transfer of emails between servers, the MDA stores emails in user mailboxes, and the MUA provides the interface for users to manage their emails.

### Explain the role of SMTP (Simple Mail Transfer Protocol) in email transmission

    SMTP, or Simple Mail Transfer Protocol, is like a postal service for emails. It's responsible for sending emails from your email app to the recipient's email server. It routes emails to the right destination, handles errors if emails can't be delivered, and ensures that only authorized users can send emails. It operates over the internet using specific ports and helps keep email communication secure. In essence, SMTP is the backbone of email transmission, making sure your messages get where they need to go.

### Differentiate between POP (Post Office Protocol) and IMAP (Internet Message Access Protocol) in terms of email retrieval

        POP (Post Office Protocol):
        It's like downloading emails to your device.
        Emails are stored on your device after downloading.
        Good for offline access but doesn't sync changes across devices by default.

        IMAP (Internet Message Access Protocol):
        It's like viewing emails on the server itself.
        Emails stay on the server, accessible from anywhere.
        Changes made to emails are synced across devices in real-time.

### Why might someone choose IMAP over POP for accessing their emails?

    People might choose IMAP over POP for accessing their emails because IMAP offers:

    Access from multiple devices while keeping emails synchronized.
    Real-time synchronization of changes made to emails across all devices.
    Centralized storage of emails on the server, accessible from anywhere with an internet connection.
    Enhanced backup and security measures implemented by email providers.
    Advanced email management features, including folder organization and efficient storage usage.

    In essence, IMAP provides greater flexibility, accessibility, and synchronization capabilities compared to POP, making it the preferred choice for users who require seamless email access across various devices and locations.

### What commands are used in SMTP, and what functions do they serve?

    EHLO/HELO: Initiates the SMTP session and identifies the sending server to the receiving server. EHLO is the extended version of HELO and provides additional capabilities.

    MAIL FROM: Specifies the email address of the sender. This command indicates who is sending the email.

    RCPT TO: Specifies the email address of the recipient(s). This command identifies who the email is being sent to.

    DATA: Indicates the start of the email message data. The actual content of the email follows this command.

    QUIT: Terminates the SMTP session and closes the connection between the sending and receiving servers.

### How does IMAP allow for concurrent access to emails across multiple devices?

    IMAP (Internet Message Access Protocol) allows for concurrent access to emails across multiple devices through its client-server architecture and synchronization mechanisms. By storing emails on the server and maintaining real-time synchronization between devices, IMAP ensures that changes made to emails, folder structures, and message statuses are consistently reflected across all endpoints. This enables users to access their emails seamlessly from different devices while maintaining message integrity and organization. IMAP's flexibility and real-time access make it a preferred choice for users who require synchronized email access across various platforms and locations.

### Discuss the advantages and disadvantages of web-based email services (webmail) compared to traditional email clients

    Web-based email services (webmail) offer accessibility from any device with an internet connection, automatic updates, and integration with other online services. However, they depend on internet connectivity, raise privacy concerns, and may have limited customization options.

    Traditional email clients provide offline access, extensive customization, and enhanced security features. Yet, they are platform-dependent, require manual updates, and can be complex to set up for some users.

    The choice between webmail and traditional email clients depends on factors such as accessibility preferences, privacy concerns, customization needs, and reliance on offline access. Each option has its own advantages and disadvantages, catering to different user preferences and requirements.

### What security considerations should be taken into account when configuring an email server?

    Configuring an email server requires attention to several security considerations to safeguard sensitive information and prevent unauthorized access. Key measures include implementing encryption for email transmissions, enforcing strong authentication mechanisms, setting up access controls and firewalls, deploying email filtering and anti-spam measures, installing anti-virus and malware protection, keeping software updated, enabling logging and monitoring, implementing data backup and recovery procedures, and providing security awareness training to users. By addressing these security considerations comprehensively, organizations can enhance the security of their email servers and mitigate the risk of security breaches and data loss.

## Vali ise Linux VM'ile MTA, MDA ning MUA. Paigalda ning seadista teenused

MTA: sendmail, **postfix**, mutt, exim jne

MDA: **Dovecot**,  Courier, Cyrus jne

MUA: SquirrelMail, **Thunderbird**, OpenWebMail jne

## Dokumenteeri vabas vormis töö käik - pane pildid lahenduse toimimisest juurde

Paigaldasin Ubuntu 22.04

### Uuendasin pakendid

```bash
sudo apt update && sudo apt upgrade -y
```

### Paigaldasin Postfix teenuse

```bash
sudo DEBIAN_PRIORITY=low apt install postfix
```

### Paigaldasin Postfix teenuse

* Internet Site

    ![](img/1.png)

* Sisesta oma serveri hostname

    ![](img/2.png)

* Sisesta oma kasutaja

    ![](img/3.png)

* Vajuta enter

    ![](img/4.png)

* Vali "No"

    ![](img/5.png)

* Vajuta enter

    ![](img/6.png)

* Vajuta enter

    ![](img/7.png)

* Vajuta enter

    ![](img/8.png)

* Vali "all"

    ![](img/9.png)

### Configureeri Postfix teenus

* Sisesta meili kausta asukoht

    ```bash
    sudo postconf -e 'home_mailbox= Maildir/'
    ```

* Määra meili kontode fail

    ```bash
    sudo postconf -e 'virtual_alias_maps= hash:/etc/postfix/virtual'
    ```

* Sisesta Meili kontod

    ```bash
    sudo nano /etc/postfix/virtual
    ```

    ![](img/10.png)

* Aktiveeri konfi fail

    ```bash
    sudo postmap /etc/postfix/virtual
    ```

* Taaskäivita teenus

    ```bash
    sudo systemctl restart postfix
    ```

* Luba Postfix tulemüürist läbi

    ```bash
    sudo ufw allow Postfix
    ```

### Meili saatmine

* Määra meili kaust

    ```bash
    echo 'export MAIL=~/Maildir' | sudo tee -a /etc/bash.bashrc | sudo tee -a /etc/profile.d/mail.sh
    ```

* Määra konfi failist meili kausta asukoht

    ```bash
    source /etc/profile.d/mail.sh
    ```

* Paigalda programm s-nail

    ```
    sudo apt install s-nail
    ```

* Konfigureeri s-nail programmi

    ```bash
    echo "set emptystart" | sudo tee -a /etc/s-nail.rc
    echo "set folder=Maildir" | sudo tee -a /etc/s-nail.rc
    echo "set record=+sent" | sudo tee -a /etc/s-nail.rc
    ```

* Saada endale meil

    ```bash
    echo 'init' | s-nail -s 'init' -Snorecord efe
    ```

* Vaata kas kaustad eksisteerivad

    ```bash
    ls -R ~/Maildir
    ```

* Loo meili sisu (See mis failis on, see saadetakse)

    ```bash
    nano ~/test_message
    ```

* Saada meil

    ```bash
    cat ~/test_message | s-nail -s 'Test email subject line' -r sysadmin@example.com destination@email.com
    ```

### Lõpptulemus

![](img/11.png)

[Algne juhend](https://www.digitalocean.com/community/tutorials/how-to-install-and-configure-postfix-as-a-send-only-smtp-server-on-ubuntu-22-04)