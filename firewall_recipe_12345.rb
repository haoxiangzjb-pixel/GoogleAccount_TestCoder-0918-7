#
# Cookbook:: firewall
# Recipe:: default
#
# Copyright:: 2025, Your Name
#

# 定义防火墙资源
firewall 'default' do
  action :create
end

# 允许SSH连接 (端口22)
firewall_rule 'ssh' do
  port     22
  protocol :tcp
  direction :in
  action    :allow
  only_if { node['firewall']['allow_ssh'] }
end

# 允许HTTP连接 (端口80)
firewall_rule 'http' do
  port     80
  protocol :tcp
  direction :in
  action    :allow
  only_if { node['firewall']['allow_http'] }
end

# 允许HTTPS连接 (端口443)
firewall_rule 'https' do
  port     443
  protocol :tcp
  direction :in
  action    :allow
  only_if { node['firewall']['allow_https'] }
end

# 允许特定IP范围访问
firewall_rule 'trusted_network' do
  source   '192.168.1.0/24'
  port     22
  protocol :tcp
  direction :in
  action    :allow
  description 'Allow SSH from trusted network'
end

# 拒绝所有其他传入连接
firewall_rule 'deny_all' do
  port     0
  protocol :tcp
  direction :in
  action    :deny
  position  100
end

# 允许所有出站连接
firewall_rule 'allow_outbound' do
  protocol :any
  direction :out
  action    :allow
end