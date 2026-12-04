---
layout: image
title: Windows Server Insider Preview Standard Core
order: 100
box: windows-server-insider-preview-standard-core
contents:
  - Windows Server Insider Preview Standard Core
  - OpenSSH Server and WinRM
  - Windows Updates disabled
  - Maintenance tasks disabled
  - Windows Defender disabled
  - UAC disabled
  - Generalized with Sysprep
  - User `vagrant` with password `vagrant` and Vagrant's default SSH key
  - 2 CPUs, 2 GB RAM
versions:
  - version: 2607.1.0
    architectures:
      amd64: [vmware_desktop]
    components:
      - OS Build 29621.1000
      - VMware Tools 13.1.0 (VMware)
  - version: 2607.0.0
    architectures:
      amd64: [hyperv, libvirt, virtualbox]
    components:
      - OS Build 29621.1000
      - VirtIO Drivers 0.1.285 (libvirt)
      - VirtualBox Guest Additions 7.2.14 (VirtualBox)
---
