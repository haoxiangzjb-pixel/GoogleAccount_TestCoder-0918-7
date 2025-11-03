#
# Cookbook:: package_installation
# Recipe:: default
#
# Copyright:: 2025, Your Name
#

# Install curl package
package 'curl' do
  action :install
end

# Example of installing multiple packages
%w[wget git vim].each do |pkg|
  package pkg do
    action :install
    notifies :run, "execute[update-package-list]", :immediately
  end
end

# Update package list
execute 'update-package-list' do
  command 'apt-get update'  # For Debian/Ubuntu systems
  action :nothing
  only_if { platform_family?('debian') }
end

log 'Package installation completed' do
  level :info
  notifies :run, 'execute[show-installed-packages]', :delayed
end

execute 'show-installed-packages' do
  command 'dpkg -l | grep -E "curl|wget|git|vim"'
  action :nothing
  only_if { platform?('ubuntu', 'debian') }
end