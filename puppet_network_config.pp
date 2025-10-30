# Puppet class for network configuration
class puppet_network_config {
  # Define network interface parameters
  $interface_name = 'eth0'
  $ip_address = '192.168.1.100'
  $netmask = '255.255.255.0'
  $gateway = '192.168.1.1'
  $dns_servers = ['8.8.8.8', '8.8.4.4']

  # Configure network interface
  file { "/etc/network/interfaces.d/${interface_name}":
    ensure  => file,
    content => template('puppet_network_config/interface.erb'),
    require => Package['network-manager'],
    notify  => Exec['restart-networking'],
  }

  # Install required network packages
  package { 'network-manager':
    ensure => installed,
  }

  # Set DNS configuration
  file { '/etc/resolv.conf':
    ensure  => file,
    content => epp('puppet_network_config/resolv.conf.epp'),
    require => Package['net-tools'],
  }

  package { 'net-tools':
    ensure => installed,
  }

  # Command to restart networking service
  exec { 'restart-networking':
    command     => '/sbin/service networking restart',
    refreshonly => true,
  }

  # Firewall configuration (optional)
  firewall { '100 allow http':
    dport  => 80,
    proto  => tcp,
    action => accept,
  }

  firewall { '101 allow https':
    dport  => 443,
    proto  => tcp,
    action => accept,
  }
}

# Define a defined type for configuring individual network interfaces
define network::interface(
  $ipaddress,
  $netmask = '255.255.255.0',
  $gateway = undef,
  $method = 'static'
) {
  # Create interface configuration file
  file { "/etc/network/interfaces.d/${name}":
    ensure  => file,
    content => "
auto ${name}
iface ${name} inet ${method}
    address ${ipaddress}
    netmask ${netmask}
    ${if $gateway { 'gateway ${gateway}' }}
",
    require => Package['network-manager'],
  }
}