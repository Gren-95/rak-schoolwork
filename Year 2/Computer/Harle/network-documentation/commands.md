# Switch and Router Commands

From the `Käsud` sheet of network plan v3. The passwords are demo ones from class.

## R1

```text
enable
  conf t
    hostname R1
    no ip domain-name lookup

    interface fa 0/0.2
      encapsulation dot1Q 2
      ip address 192.168.2.1 255.255.255.0

    interface fa 0/0.3
      encapsulation dot1Q 3
      ip address 192.168.3.1 255.255.255.0

    interface fa 0/0.4
      encapsulation dot1Q 4
      ip address 192.168.4.1 255.255.255.0

    interface fa 0/0.5
      encapsulation dot1Q 5
      ip address 192.168.5.1 255.255.255.0
```

```text
enable
  conf t
    ip dhcp pool PC.2
      network 192.168.2.0 255.255.255.0
      default-router 192.168.2.1
      dns-server 192.168.2.1

    ip dhcp pool MOB.3
      network 192.168.3.0 255.255.255.0
      default-router 192.168.3.1
      dns-server 192.168.3.1

    ip dhcp pool IPTEL.4
      network 192.168.4.0 255.255.255.0
      default-router 192.168.4.1
      dns-server 192.168.4.1
      option 150 ip 192.168.4.1

    ip dhcp pool IPP.5
      network 192.168.5.0 255.255.255.0
      default-router 192.168.5.1
      dns-server 192.168.5.1
```

```text
enable
  conf t
    ip dhcp excluded-address 192.168.2.1 192.168.2.99
    ip dhcp excluded-address 192.168.2.201 192.168.2.254
    ip dhcp excluded-address 192.168.3.1 192.168.3.99
    ip dhcp excluded-address 192.168.3.201 192.168.3.254
    ip dhcp excluded-address 192.168.4.1 192.168.4.99
    ip dhcp excluded-address 192.168.4.201 192.168.4.254
    ip dhcp excluded-address 192.168.5.1 192.168.5.99
    ip dhcp excluded-address 192.168.5.201 192.168.5.254
```

```text
enable
  conf t
    telephony-service
      max-ephones 10
      max-dn 10
      ip source-address 192.168.4.1 port 2000
#       auto assign 1 to 2
#       auto assign 3 to 4
      auto assign 1 to 10

      ephone-dn 3
        number 1030

      ephone-dn 2
        number 1020

      ephone-dn 1
        number 1010

      ephone 1 *****
        type 7960
        button 1:1

      ephone 2 *****
        type 7960
        button 1:2
```

## CSW_11

```text
enable
  conf t
    hostname CSW_11
    interface gig 0/2
      switchport mode trunk
      switchport trunk native vlan 999

    vlan 2
      name PC
    vlan 3
      name MOB
    vlan 4
      name IPTEL
    vlan 5
      name IPP
    vlan 99
      name Managment
    vlan 999
      name Native
```

## CSW_10

```text
enable
  conf t
    hostname CSW_10
    interface fa 0/24
      switchport mode trunk
      switchport trunk allowed vlan all
      switchport trunk native vlan 999

    vlan 2
      name PC
    vlan 3
      name MOB
    vlan 4
      name IPTEL
    vlan 5
      name IPP
    vlan 99
      name Managment
    vlan 999
      name Native

    enable secret Par240XXX
    service password-encryption
    username admin privilege 15 sec Par240XXX
    ip domain-name test.lan
    no ip domain-lookup

    interface vlan 1
      ip address 192.168.0.69 255.255.255.0
      no shut

    line vty 0 15
      login local
      transport input ssh
      banner motd "motd banner"
      ip ssh version 2
      crypto key generate rsa

    interface range fa0/1 - 2
      switchport access vlan 2
    interface range fa0/3 - 4
      switchport access vlan 3
    interface range fa0/5 - 6
      switchport access vlan 4
      switchport voice vlan 4 #or 150?
    interface range fa0/7 - 8
      switchport access vlan 5
```
