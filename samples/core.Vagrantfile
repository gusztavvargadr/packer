# On macOS 27.2.1, retrying a refused non-blocking connect returns EISCONN, so Ruby's
# Socket.tcp with connect_timeout returns an unconnected socket and Vagrant reports every
# forwarded port as in use (#652). A port is in use only if the socket has a peer.
if Vagrant::Util::Platform.darwin?
  require "vagrant/util/is_port_open"

  module Vagrant::Util::IsPortOpen
    def is_port_open?(host, port)
      socket = Socket.tcp(host, port, connect_timeout: 0.1)
      begin
        socket.remote_address
        true
      rescue Errno::EINVAL, Errno::ENOTCONN
        false
      ensure
        socket.close
      end
    rescue Errno::ETIMEDOUT, Errno::ECONNREFUSED, Errno::EHOSTUNREACH, \
        Errno::ENETUNREACH, Errno::EACCES, Errno::ENOTCONN, Errno::EALREADY
      false
    end
  end
end

Vagrant.configure("2") do |config|
  config.vm.provider "hyperv" do |provider, override|
    hyperv_network_bridge = ENV.fetch("VAGRANT_HYPERV_NETWORK_BRIDGE", "Default Switch")
    override.vm.network "private_network", bridge: hyperv_network_bridge
  end

  config.vm.synced_folder ".", "/vagrant", disabled: true
end

def config_vm_define(config, vm_name, box_name, box_architecture = nil)
  box_author = ENV["VAGRANT_BOX_AUTHOR"] || "gusztavvargadr"
  box_author = box_author.to_s.strip
  box_url = ENV["VAGRANT_BOX_URL"]
  box_url = box_url.to_s.strip

  box = !box_url.empty? ? "#{box_author}-test/#{box_name}" : "#{box_author}/#{box_name}"

  config.vm.define vm_name, autostart: false do |config|
    config.vm.box = box
    config.vm.box_url = box_url unless box_url.empty?
    config.vm.box_architecture = box_architecture unless box_architecture.nil?
  end
end
