---
layout: image
title: Development on Ubuntu 22.04
order: 40
box: development-ubuntu-2204
contents:
  - Git
  - Docker Engine
  - .NET SDK
  - Ubuntu Desktop 22.04 LTS
  - OpenSSH Server
  - User `vagrant` with password `vagrant` and Vagrant's default SSH key
  - 4 CPUs, 8 GB RAM
versions:
  - version: 2611.0.0
    architectures:
      amd64: [hyperv, libvirt, virtualbox, vmware_desktop]
      arm64: [virtualbox, vmware_desktop]
    components:
      - OS Release 22.04.5
      - Kernel 6.8.0-1074-azure (Hyper-V)
      - Kernel 5.15.0-204-generic (libvirt, VirtualBox, VMware)
      - qemu-guest-agent 6.2 (libvirt)
      - VirtualBox Guest Additions 7.2.22 (AMD64 VirtualBox)
      - open-vm-tools 12.3.5 (VMware)
      - Git 2.56.1
      - Docker Engine 29.10.1
      - Docker Compose 5.8.1
      - .NET SDK 10.0.115, 9.0.124, 8.0.134
---
