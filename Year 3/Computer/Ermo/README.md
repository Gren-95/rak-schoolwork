# IT Infrastructure: Third Year (Rakvere Ametikool)

Infrastructure diagrams and Proxmox automation files. The diagrams are mostly in Estonian and include work by several classmates.

## Contents

| Folder | Topic |
| --- | --- |
| [`small-business-network`](small-business-network/readme.md) | Network and backup diagrams for a small business |
| [`high-availability`](high-availability/readme.md) | Diagrams of a highly available service across data centers |
| [`proxmox-terraform`](proxmox-terraform/readme.md) | Creating Ubuntu virtual machines on Proxmox with cloud-init and Terraform |

## Structure

```text
.
├── high-availability/
│   ├── readme.md
│   ├── assignment.pdf
│   └── diagrams (.png, .jpg)
├── proxmox-terraform/
│   ├── readme.md
│   ├── create-ubuntu-template.sh
│   └── terraform/
└── small-business-network/
    ├── readme.md
    └── diagrams (.png, .jpg)
```

`small-business-network/efe.png` and `high-availability/efe-minecraft-server.png` contain their draw.io source, so they can be opened and edited at [draw.io](https://app.diagrams.net).

## Cheat sheets

From [Christian Lempa's cheat sheets](https://github.com/ChristianLempa/cheat-sheets), as they were in October 2023: [proxmox](https://github.com/ChristianLempa/cheat-sheets/blob/3fff7a0835542f68a0ef18d364a0ad65af50ac5e/infra/proxmox.md), [proxmox-terraform](https://github.com/ChristianLempa/cheat-sheets/blob/3fff7a0835542f68a0ef18d364a0ad65af50ac5e/infra/proxmox-terraform.md), [proxmox-api](https://github.com/ChristianLempa/cheat-sheets/blob/3fff7a0835542f68a0ef18d364a0ad65af50ac5e/infra/proxmox-api.md), [terraform](https://github.com/ChristianLempa/cheat-sheets/blob/3fff7a0835542f68a0ef18d364a0ad65af50ac5e/tools/terraform.md), [packer](https://github.com/ChristianLempa/cheat-sheets/blob/3fff7a0835542f68a0ef18d364a0ad65af50ac5e/tools/packer.md), [kubectl](https://github.com/ChristianLempa/cheat-sheets/blob/3fff7a0835542f68a0ef18d364a0ad65af50ac5e/kubernetes/kubectl.md), [k3s](https://github.com/ChristianLempa/cheat-sheets/blob/3fff7a0835542f68a0ef18d364a0ad65af50ac5e/kubernetes/k3s.md), [helm](https://github.com/ChristianLempa/cheat-sheets/blob/3fff7a0835542f68a0ef18d364a0ad65af50ac5e/kubernetes/helm.md), [zfs](https://github.com/ChristianLempa/cheat-sheets/blob/3fff7a0835542f68a0ef18d364a0ad65af50ac5e/infra/zfs.md).
