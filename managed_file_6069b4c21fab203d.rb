#
# Cookbook Name:: file_manager
# Resource Name:: managed_file
#
# Custom resource para gestionar archivos con Chef
#

provides :managed_file

property :path, String, name_property: true
property :content, String, default: ''
property :source, String
property :cookbook, String, default: 'file_manager'
property :mode, String, default: '0644'
property :owner, String, default: 'root'
property :group, String, default: 'root'
property :backup, Integer, default: 5
property :sensitive, [true, false], default: false
property :action_type, Symbol, equal_to: [:create, :delete, :touch], default: :create

action :create do
  if new_resource.source
    template new_resource.path do
      source new_resource.source
      cookbook new_resource.cookbook
      mode new_resource.mode
      owner new_resource.owner
      group new_resource.group
      backup new_resource.backup
      sensitive new_resource.sensitive
      action :create
    end
  else
    file new_resource.path do
      content new_resource.content
      mode new_resource.mode
      owner new_resource.owner
      group new_resource.group
      backup new_resource.backup
      sensitive new_resource.sensitive
      action :create
    end
  end
end

action :delete do
  file new_resource.path do
    action :delete
  end
end

action :touch do
  execute "touch #{new_resource.path}" do
    not_if { ::File.exist?(new_resource.path) }
  end
end
