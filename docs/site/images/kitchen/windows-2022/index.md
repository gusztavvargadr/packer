---
layout: image
title: Kitchen on Windows 2022
order: 20
box: kitchen-windows-2022
contents:
  - Cinc Client
  - Windows Server 2022 Standard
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
      - OS Build 20348.5870
      - VirtIO Drivers 0.1.302 (libvirt)
      - VirtualBox Guest Additions 7.2.22 (VirtualBox)
      - VMware Tools 13.1.5 (VMware)
      - Cinc Client 18.11.11
---
