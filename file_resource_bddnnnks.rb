#
# Cookbook:: file_manager
# Resource:: file_manage
#
# Custom resource to manage files with common operations

provides :file_manage

property :path, String, name_property: true, required: true
property :content, String, default: ''
property :source, String
property :owner, String, default: 'root'
property :group, String, default: 'root'
property :mode, String, default: '0644'
property :action_type, Symbol, equal_to: [:create, :delete, :modify], default: :create
property :backup, [true, false], default: true
property :sensitive, [true, false], default: false

action :create do
  file new_resource.path do
    content new_resource.content
    source new_resource.source if new_resource.source
    owner new_resource.owner
    group new_resource.group
    mode new_resource.mode
    backup new_resource.backup
    sensitive new_resource.sensitive
    action :create
  end
end

action :delete do
  file new_resource.path do
    action :delete
  end
end

action :modify do
  file new_resource.path do
    content new_resource.content if new_resource.content != ''
    owner new_resource.owner
    group new_resource.group
    mode new_resource.mode
    backup new_resource.backup
    sensitive new_resource.sensitive
    action :modify
  end
end
