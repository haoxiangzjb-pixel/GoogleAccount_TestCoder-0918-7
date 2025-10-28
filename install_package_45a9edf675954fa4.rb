#
# Cookbook:: default
# Recipe:: install_package_45a9edf675954fa4
#
# Copyright:: 2024, Your Name
#

# Install a package using Chef
package 'curl' do
  action :install
end

# Example of installing different packages based on platform
case node['platform_family']
when 'debian'
  package 'wget' do
    action :install
  end
when 'rhel', 'fedora'
  package 'wget' do
    action :install
  end
end

# Install multiple packages
%w[git vim nano].each do |pkg|
  package pkg do
    action :install
  end
end