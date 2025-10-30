# Exemplo de receita Chef que usa um template para gerar um arquivo de configuração

template '/workspace/chef_config/generated_config.conf' do
  source 'app_config.erb'
  variables(
    database_host: 'localhost',
    database_port: 5432,
    app_name: 'MyApplication',
    log_level: 'info'
  )
  action :create
end