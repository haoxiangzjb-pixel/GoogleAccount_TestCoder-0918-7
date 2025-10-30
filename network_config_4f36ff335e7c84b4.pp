# Puppet class for network configuration
class network_config (
  String $interface = 'eth0',
  String $ip_address = '192.168.1.100',
  String $netmask = '255.255.255.0',
  String $gateway = '192.168.1.1',
  Array[String] $dns_servers = ['8.8.8.8', '8.8.4.4'],
) {
  # Install network utilities
  package { 'net-tools':
    ensure => installed,
  }

  # Configure network interface
  file { "/etc/network/interfaces.d/${interface}":
    ensure  => file,
    content => template('network_config/interface.erb'),
    require => Package['net-tools'],
    notify  => Exec['restart-network'],
  }

  # Set up DNS servers
  file { '/etc/resolv.conf':
    ensure  => file,
    content => epp('network_config/resolv.conf.epp', { 'dns_servers' => $dns_servers }),
    require => Package['net-tools'],
  }

  # Restart network service after changes
  exec { 'restart-network':
    command     => '/bin/systemctl restart networking',
    onlyif      => '/bin/systemctl is-active networking',
    refreshonly => true,
  }

  # Firewall rules for common services
  firewall { '100 allow SSH':
    dport  => 22,
    proto  => tcp,
    action => accept,
    before => Exec['restart-network'],
  }

  firewall { '101 allow HTTP':
    dport  => 80,
    proto  => tcp,
    action => accept,
    before => Exec['restart-network'],
  }

  firewall { '102 allow HTTPS':
    dport  => 443,
    proto  => tcp,
    action => accept,
    before => Exec['restart-network'],
  }
}

# Define a network interface resource type
define network_interface (
  String $ip,
  String $mask = '255.255.255.0',
  Optional[String] $gw = undef,
) {
  file { "/etc/network/interfaces.d/${name}":
    ensure  => file,
    content => inline_template("
# Interface configuration for <%= @name %>
auto <%= @name %>
iface <%= @name %> inet static
  address <%= @ip %>
  netmask <%= @mask %>
<% if @gw -%>
  gateway <%= @gw %>
<% end -%>
"),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }
}