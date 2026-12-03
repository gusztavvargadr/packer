packer {
  required_plugins {
    virtualbox = {
      version = "~> 1.1.4"
      source  = "github.com/hashicorp/virtualbox"
    }
  }
}

locals {
  virtualbox_build = local.image_provider == "virtualbox"
}

locals {
  virtualbox_source_options = {
    audio_controller     = "ac97"
    chipset              = "piix3"
    guest_additions_mode = "disable"
    firmware             = "efi"
    nested_virt          = false
    hard_drive_interface = "sata"
    iso_interface        = "ide"
    gfx_controller       = "vboxsvga"
    gfx_vram_size        = 64
    keyboard             = "ps2"
    mouse                = "ps2"
    nic_type             = "82540EM"
    post_shutdown_delay  = "15s"
    keep_registered      = true
    skip_export          = true
    usb                  = false
    usb_controller       = "ehci"
  }
}

locals {
  virtualbox_image_options = lookup(local.image_options, "virtualbox", {})

  virtualbox_boot_command_key_buffer = lookup(local.virtualbox_image_options, "boot_command_key_buffer", "false") == "true" ? join("", [for index in range(32) : " "]) : ""
  virtualbox_remove_ide_controller   = lookup(local.virtualbox_image_options, "remove_ide_controller", "false") == "true"

  virtualbox_boot_drivers_enabled       = local.native_build && local.image_provider == "virtualbox" && lookup(local.virtualbox_image_options, "boot_driver_iso_url", "") != ""
  virtualbox_boot_drivers_iso_url       = lookup(local.virtualbox_image_options, "boot_driver_iso_url", "")
  virtualbox_boot_drivers_iso_checksum  = trimprefix(lookup(local.virtualbox_image_options, "boot_driver_iso_checksum", ""), "sha256:")
  virtualbox_boot_drivers_iso_directory = lookup(local.virtualbox_image_options, "boot_driver_iso_directory", "")
  virtualbox_boot_drivers_directory     = "${local.artifacts_directory}/boot-drivers"
  virtualbox_boot_driver_files          = local.virtualbox_boot_drivers_enabled ? ["${local.virtualbox_boot_drivers_directory}/*"] : []

  virtualbox_iso_source_options = merge(local.source_options_build, local.virtualbox_source_options, local.virtualbox_image_options)
  virtualbox_iso_boot_command = [
    for index, command in local.virtualbox_iso_source_options.boot_command : index == 0 ? command : "${local.virtualbox_boot_command_key_buffer}${command}"
  ]
}

source "virtualbox-iso" "core" {
  vm_name          = local.virtualbox_iso_source_options.vm_name
  headless         = local.virtualbox_iso_source_options.headless
  output_directory = local.virtualbox_iso_source_options.output_directory

  cpus         = local.virtualbox_iso_source_options.cpus
  memory       = local.virtualbox_iso_source_options.memory
  disk_size    = local.virtualbox_iso_source_options.disk_size
  iso_urls     = local.virtualbox_iso_source_options.iso_urls
  iso_checksum = local.virtualbox_iso_source_options.iso_checksum
  cd_content   = local.virtualbox_iso_source_options.cd_content
  cd_files     = local.virtualbox_boot_driver_files

  audio_controller     = local.virtualbox_iso_source_options.audio_controller
  chipset              = local.virtualbox_iso_source_options.chipset
  guest_additions_mode = local.virtualbox_iso_source_options.guest_additions_mode
  firmware             = local.virtualbox_iso_source_options.firmware
  gfx_controller       = local.virtualbox_iso_source_options.gfx_controller
  gfx_vram_size        = local.virtualbox_iso_source_options.gfx_vram_size
  guest_os_type        = local.virtualbox_iso_source_options.guest_os_type
  hard_drive_interface = local.virtualbox_iso_source_options.hard_drive_interface
  iso_interface        = local.virtualbox_iso_source_options.iso_interface
  keyboard             = local.virtualbox_iso_source_options.keyboard
  mouse                = local.virtualbox_iso_source_options.mouse
  nested_virt          = local.virtualbox_iso_source_options.nested_virt
  nic_type             = local.virtualbox_iso_source_options.nic_type
  post_shutdown_delay  = local.virtualbox_iso_source_options.post_shutdown_delay
  usb                  = local.virtualbox_iso_source_options.usb
  usb_controller       = local.virtualbox_iso_source_options.usb_controller

  # Remove the plugin-created IDE controller when the selected image cannot assign it.
  vboxmanage = local.virtualbox_remove_ide_controller ? [
    ["storagectl", "{{.Name}}", "--name", "IDE", "--remove"]
  ] : []

  boot_command           = local.virtualbox_iso_boot_command
  boot_keygroup_interval = lookup(local.virtualbox_image_options, "boot_keygroup_interval", "100ms")
  boot_wait              = local.virtualbox_iso_source_options.boot_wait
  shutdown_command       = local.virtualbox_iso_source_options.shutdown_command
  shutdown_timeout       = local.virtualbox_iso_source_options.shutdown_timeout
  keep_registered        = local.virtualbox_iso_source_options.keep_registered
  skip_export            = local.virtualbox_iso_source_options.skip_export

  communicator = local.communicator.type
  ssh_username = local.communicator.username
  ssh_password = local.communicator.password
  ssh_timeout  = local.communicator.timeout
}

locals {
  virtualbox_ovf_source_options = merge(local.source_options_build, local.virtualbox_source_options, local.virtualbox_image_options)
}

source "virtualbox-ovf" "core" {
  vm_name          = local.virtualbox_ovf_source_options.vm_name
  headless         = local.virtualbox_ovf_source_options.headless
  output_directory = local.virtualbox_ovf_source_options.output_directory

  source_path     = "${local.virtualbox_ovf_source_options.import_directory}/${join("", fileset(local.virtualbox_ovf_source_options.import_directory, "image/*.ovf"))}"
  import_flags    = ["--basefolder", local.virtualbox_ovf_source_options.output_directory]
  keep_registered = local.virtualbox_ovf_source_options.keep_registered
  skip_export     = local.virtualbox_ovf_source_options.skip_export

  guest_additions_mode = local.virtualbox_ovf_source_options.guest_additions_mode
  post_shutdown_delay  = local.virtualbox_ovf_source_options.post_shutdown_delay

  boot_command     = local.virtualbox_ovf_source_options.boot_command
  boot_wait        = local.virtualbox_ovf_source_options.boot_wait
  shutdown_command = local.virtualbox_ovf_source_options.shutdown_command
  shutdown_timeout = local.virtualbox_ovf_source_options.shutdown_timeout

  communicator = local.communicator.type
  ssh_username = local.communicator.username
  ssh_password = local.communicator.password
  ssh_timeout  = local.communicator.timeout

  pause_before_connecting = local.virtualbox_ovf_source_options.pause_before_connecting
}
