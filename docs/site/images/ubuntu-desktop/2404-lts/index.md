---
layout: image
title: Ubuntu Desktop 24.04 LTS
order: 20
box: ubuntu-desktop-2404-lts
contents:
  - Ubuntu Desktop 24.04 LTS
  - OpenSSH Server
  - User `vagrant` with password `vagrant` and Vagrant's default SSH key
  - 2 CPUs, 4 GB RAM
versions:
  - version: 2611.0.0
    architectures:
      amd64: [hyperv, libvirt, virtualbox, vmware_desktop]
      arm64: [virtualbox, vmware_desktop]
    components:
      - OS Release 24.04.5
      - Kernel 7.0.0-1020-azure (Hyper-V)
      - Kernel 7.0.0-44-generic (libvirt, VirtualBox, VMware)
      - qemu-guest-agent 8.2.2 (libvirt)
      - VirtualBox Guest Additions 7.2.22 (AMD64 VirtualBox)
      - open-vm-tools 13.0.10 (VMware)
---
