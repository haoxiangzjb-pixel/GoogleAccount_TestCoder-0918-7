# Puppet class for network configuration
class puppet_network_config {
  # Parameters for network configuration
  $interface = $facts['networking']['primary'],
  $ip_address = undef,
  $netmask = undef,
  $gateway = undef,
  $dns_servers = [],
  $dhcp = true
) {
  
  # Configure network interface
  if $ip_address and $netmask {
    # Static IP configuration
    file { "/etc/network/interfaces.d/${interface}":
      ensure  => file,
      content => template('puppet_network_config/interface.erb'),
      require => Package['network-manager'],
      notify  => Service['networking'],
    }
  } elsif $dhcp == true {
    # DHCP configuration (default)
    file { "/etc/network/interfaces.d/${interface}":
      ensure  => file,
      content => template('puppet_network_config/dhcp_interface.erb'),
      require => Package['network-manager'],
      notify  => Service['networking'],
    }
  }

  # Configure DNS servers if provided
  if $dns_servers {
    file { '/etc/resolv.conf':
      ensure  => file,
      content => epp('puppet_network_config/resolv.conf.epp', {
        'dns_servers' => $dns_servers
      }),
      require => Package['netbase'],
    }
  }

  # Configure default gateway if provided
  if $gateway {
    file { '/etc/network/interfaces.d/gateway':
      ensure  => file,
      content => epp('puppet_network_config/gateway.epp', {
        'gateway' => $gateway
      }),
      require => Package['network-manager'],
      notify  => Service['networking'],
    }
  }

  # Ensure network manager package is installed
  package { 'network-manager':
    ensure => installed,
  }

  # Ensure networking service is running
  service { 'networking':
    ensure  => running,
    enable  => true,
    require => Package['network-manager'],
  }
}

# Define to configure a specific network interface
define puppet_network_config::interface (
  String $ip,
  String $netmask,
  Optional[String] $gateway = undef,
  Boolean $dhcp = false,
) {
  # Create interface configuration file
  file { "/etc/network/interfaces.d/${name}":
    ensure  => file,
    content => epp('puppet_network_config/custom_interface.epp', {
      'interface_name' => $name,
      'ip_address'     => $ip,
      'netmask'        => $netmask,
      'gateway'        => $gateway,
      'dhcp'           => $dhcp,
    }),
    require => Package['network-manager'],
    notify  => Service['networking'],
  }
}