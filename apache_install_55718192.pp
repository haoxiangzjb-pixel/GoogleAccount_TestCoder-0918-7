class { 'apache':
  service_name => 'apache2',
  package_name => 'apache2',
  default_vhost_port => 80,
}

apache::vhost { 'default':
  port    => 80,
  docroot => '/var/www/html',
}

service { 'apache2':
  ensure   => running,
  enable   => true,
  require  => Class['apache'],
}
