---
layout: image
title: Docker on Windows 2025 Core
order: 30
box: docker-community-windows-server-core
contents:
  - Docker Engine
  - Windows Server 2025 Standard Core
  - OpenSSH Server and WinRM
  - Windows Updates disabled
  - Maintenance tasks disabled
  - Windows Defender disabled
  - UAC disabled
  - Generalized with Sysprep
  - User `vagrant` with password `vagrant` and Vagrant's default SSH key
  - 2 CPUs, 2 GB RAM
versions:
  - version: 2611.0.0
    architectures:
      amd64: [hyperv, libvirt, virtualbox, vmware_desktop]
    components:
      - OS Build 26100.33822
      - VirtIO Drivers 0.1.302 (libvirt)
      - VirtualBox Guest Additions 7.2.22 (VirtualBox)
      - VMware Tools 13.1.5 (VMware)
      - Docker Engine 29.9.3
      - Docker Compose 5.8.1
---
