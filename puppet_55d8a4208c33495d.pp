# A Puppet class for network configuration
class puppet_network_config {
  # Parameters for network configuration
  $interface = $facts['networking']['primary'],
  $ip_address = '192.168.1.100',
  $netmask = '255.255.255.0',
  $gateway = '192.168.1.1',
  $dns_servers = ['8.8.8.8', '8.8.4.4']
) {
  
  # Configure network interface
  file { "/etc/network/interfaces.d/${interface}":
    ensure  => file,
    content => template('puppet_network_config/interface.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    require => Package['network-manager'],
    notify  => Service['networking'],
  }

  # Set static IP configuration
  exec { "configure_ip_${interface}":
    command     => "/sbin/ifconfig ${interface} ${ip_address} netmask ${netmask}",
    onlyif      => "/bin/expr '${ip_address}' : '[0-9][0-9]*\.[0-9][0-9]*\.[0-9][0-9]*\.[0-9][0-9]*$' >/dev/null",
    refreshonly => true,
  }

  # Configure DNS settings
  file { '/etc/resolv.conf':
    ensure  => file,
    content => "nameserver ${dns_servers[0]}\nnameserver ${dns_servers[1]}\n",
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }

  # Configure routing
  exec { "add_default_route":
    command     => "/sbin/ip route add default via ${gateway}",
    onlyif      => "/bin/expr '${gateway}' : '[0-9][0-9]*\.[0-9][0-9]*\.[0-9][0-9]*\.[0-9][0-9]*$' >/dev/null",
    refreshonly => true,
  }

  # Ensure networking service is running
  service { 'networking':
    ensure  => running,
    enable  => true,
    require => [
      File['/etc/network/interfaces.d/${interface}'],
      File['/etc/resolv.conf'],
    ],
  }
}

# Alternative implementation for systemd-based systems
class puppet_network_config::systemd (
  $interface = $facts['networking']['primary'],
  $ip_address = '192.168.1.100',
  $prefix_length = 24,
  $gateway = '192.168.1.1',
  $dns_servers = ['8.8.8.8', '8.8.4.4']
) {
  
  # Create systemd network configuration
  file { "/etc/systemd/network/${interface}.network":
    ensure  => file,
    content => template('puppet_network_config/systemd_interface.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    require => Package['systemd'],
    notify  => Service['systemd-networkd'],
  }

  # Ensure systemd-networkd service is running
  service { 'systemd-networkd':
    ensure => running,
    enable => true,
  }
}