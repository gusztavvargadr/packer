---
layout: image
title: Windows 11 Version 22H2 Enterprise
order: 60
box: windows-11-22h2-enterprise
retired: true
contents:
  - Windows 11 Version 22H2 Enterprise
  - OpenSSH Server and WinRM
  - Windows Updates disabled
  - Maintenance tasks disabled
  - Windows Defender disabled
  - UAC disabled
  - Generalized with Sysprep
  - User `vagrant` with password `vagrant` and Vagrant's default SSH key
  - 2 CPUs, 4 GB RAM
versions:
  - version: 2511.0.0
    architectures:
      amd64: [hyperv, libvirt, virtualbox, vmware_desktop]
    components:
      - OS Build 22621.6060
      - VirtIO Drivers 0.1.285 (libvirt)
      - VirtualBox Guest Additions 7.2.4 (VirtualBox)
      - VMware Tools 13.0.1 (VMware)
---
