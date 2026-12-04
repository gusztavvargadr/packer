---
layout: image
title: Development on Windows 2022
order: 20
box: development-windows-2022
contents:
  - Git
  - Docker Engine
  - .NET SDK
  - Windows Server 2022 Standard
  - OpenSSH Server and WinRM
  - Windows Updates disabled
  - Maintenance tasks disabled
  - Windows Defender disabled
  - UAC disabled
  - Generalized with Sysprep
  - User `vagrant` with password `vagrant` and Vagrant's default SSH key
  - 4 CPUs, 8 GB RAM
versions:
  - version: 2611.0.0
    architectures:
      amd64: [hyperv, libvirt, virtualbox, vmware_desktop]
    components:
      - OS Build 20348.5870
      - VirtIO Drivers 0.1.302 (libvirt)
      - VirtualBox Guest Additions 7.2.22 (VirtualBox)
      - VMware Tools 13.1.5 (VMware)
      - Git 2.56.1.windows.2
      - Docker Engine 29.9.3
      - Docker Compose 5.8.1
      - .NET SDK 10.0.404, 9.0.321, 8.0.428
---
