#
# Cookbook:: my_cookbook
# Resource:: managed_file
#
# Custom resource para gestionar archivos

provides :managed_file

property :path, String, name_property: true, description: 'Ruta completa del archivo'
property :content, String, default: '', description: 'Contenido del archivo'
property :source, String, description: 'Plantilla a usar como fuente'
property :cookbook, String, description: 'Cookbook donde buscar la plantilla'
property :mode, String, default: '0644', description: 'Permisos del archivo'
property :owner, String, default: 'root', description: 'Propietario del archivo'
property :group, String, default: 'root', description: 'Grupo del archivo'
property :backup, Integer, default: 5, description: 'Número de copias de seguridad'
property :sensitive, [true, false], default: false, description: 'Si el contenido es sensible'
property :variables, Hash, default: {}, description: 'Variables para la plantilla'
property :action_type, Symbol, equal_to: [:create, :delete, :touch], default: :create, description: 'Tipo de acción'

action :create do
  if new_resource.source
    template new_resource.path do
      source new_resource.source
      cookbook new_resource.cookbook if new_resource.cookbook
      mode new_resource.mode
      owner new_resource.owner
      group new_resource.group
      backup new_resource.backup
      sensitive new_resource.sensitive
      variables new_resource.variables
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
  file new_resource.path do
    action :touch
  end
end
