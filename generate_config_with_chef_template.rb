#!/usr/bin/env ruby

require 'erb'
require 'securerandom'

# Definindo as variáveis que seriam usadas no template Chef
template_variables = {
  database_host: 'localhost',
  database_port: 5432,
  app_name: 'MyApplication',
  log_level: 'info'
}

# Lendo o template ERB
template_file = '/workspace/chef_config/templates/app_config.erb'
template_content = File.read(template_file)

# Criando o template ERB
erb_template = ERB.new(template_content)

# Definindo as variáveis no contexto do template
template_variables.each do |key, value|
  instance_variable_set("@#{key}", value)
end

# Gerando o conteúdo do arquivo de configuração
generated_config = erb_template.result(binding)

# Gerando um nome aleatório para o arquivo de saída
random_filename = "/workspace/config_#{SecureRandom.hex(8)}.conf"

# Escrevendo o conteúdo gerado no arquivo com nome aleatório
File.write(random_filename, generated_config)

puts "Arquivo de configuração gerado com sucesso: #{random_filename}"
puts "Conteúdo gerado:"
puts generated_config