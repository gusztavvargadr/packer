---
layout: image
title: Ubuntu Server 24.04 LTS
order: 20
box: ubuntu-server-2404-lts
contents:
  - Ubuntu Server 24.04 LTS
  - OpenSSH Server
  - User `vagrant` with password `vagrant` and Vagrant's default SSH key
  - 2 CPUs, 2 GB RAM
versions:
  - version: 2611.0.0
    architectures:
      amd64: [hyperv, libvirt, virtualbox, vmware_desktop]
      arm64: [virtualbox, vmware_desktop]
    components:
      - OS Release 24.04.5
      - Kernel 7.0.0-1020-azure (Hyper-V)
      - Kernel 6.8.0-151-generic (libvirt, VirtualBox, VMware)
      - qemu-guest-agent 8.2.2 (libvirt)
      - VirtualBox Guest Additions 7.2.22 (AMD64 VirtualBox)
      - open-vm-tools 13.0.10 (VMware)
---
