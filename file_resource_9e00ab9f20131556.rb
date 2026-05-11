#
# Custom Chef Resource: file_manage
# Gestiona archivos con propiedades avanzadas
#

require 'fileutils'

provides :file_manage

property :path, String, name_property: true, required: true
property :content, String
property :source, String
property :owner, String, default: 'root'
property :group, String, default: 'root'
property :mode, String, default: '0644'
property :action_type, Symbol, equal_to: [:create, :delete, :modify], default: :create
property :backup, [TrueClass, FalseClass], default: false
property :sensitive, [TrueClass, FalseClass], default: false

action :create do
  converge_by "Creating file #{new_resource.path}" do
    # Crear copia de seguridad si se solicita
    if new_resource.backup && ::File.exist?(new_resource.path)
      backup_file = "#{new_resource.path}.bak.#{Time.now.to_i}"
      FileUtils.cp(new_resource.path, backup_file)
      Chef::Log.info("Backup created: #{backup_file}")
    end

    # Determinar el contenido
    file_content = if new_resource.content
                     new_resource.content
                   elsif new_resource.source
                     IO.read(new_resource.source)
                   else
                     ''
                   end

    # Escribir el archivo
    File.open(new_resource.path, 'w') do |f|
      f.write(file_content)
    end

    # Establecer permisos y propiedad
    FileUtils.chmod(new_resource.mode, new_resource.path)
    FileUtils.chown(new_resource.owner, new_resource.group, new_resource.path)

    Chef::Log.info("File created: #{new_resource.path}")
  end
end

action :delete do
  converge_by "Deleting file #{new_resource.path}" do
    if ::File.exist?(new_resource.path)
      # Crear copia de seguridad antes de eliminar si se solicita
      if new_resource.backup
        backup_file = "#{new_resource.path}.bak.#{Time.now.to_i}"
        FileUtils.cp(new_resource.path, backup_file)
        Chef::Log.info("Backup created before deletion: #{backup_file}")
      end

      FileUtils.rm(new_resource.path)
      Chef::Log.info("File deleted: #{new_resource.path}")
    else
      Chef::Log.info("File does not exist, nothing to delete: #{new_resource.path}")
    end
  end
end

action :modify do
  converge_by "Modifying file #{new_resource.path}" do
    unless ::File.exist?(new_resource.path)
      raise Chef::Exceptions::FileNotFound, "File not found: #{new_resource.path}"
    end

    # Crear copia de seguridad si se solicita
    if new_resource.backup
      backup_file = "#{new_resource.path}.bak.#{Time.now.to_i}"
      FileUtils.cp(new_resource.path, backup_file)
      Chef::Log.info("Backup created: #{backup_file}")
    end

    # Modificar contenido si se proporciona
    if new_resource.content
      File.open(new_resource.path, 'w') do |f|
        f.write(new_resource.content)
      end
    end

    # Actualizar permisos y propiedad
    FileUtils.chmod(new_resource.mode, new_resource.path)
    FileUtils.chown(new_resource.owner, new_resource.group, new_resource.path)

    Chef::Log.info("File modified: #{new_resource.path}")
  end
end

# Marcar como sensible si corresponde
sensitive new_resource.sensitive if respond_to?(:sensitive)
