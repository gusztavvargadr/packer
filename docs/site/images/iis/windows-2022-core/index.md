---
layout: image
title: IIS on Windows 2022 Core
order: 30
box: iis-windows-server-core
contents:
  - IIS
  - .NET and .NET Framework
  - Windows Server 2022 Standard Core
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
      - OS Build 20348.2113
      - VirtIO Drivers 0.1.302 (libvirt)
      - VirtualBox Guest Additions 7.2.22 (VirtualBox)
      - VMware Tools 13.1.5 (VMware)
      - .NET and ASP.NET Core runtimes 11.0.0, 10.0.15, 9.0.23, 8.0.34
---
