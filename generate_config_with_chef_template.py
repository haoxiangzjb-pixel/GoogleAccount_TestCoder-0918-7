#!/usr/bin/env python3

import random
import string
from pathlib import Path

def generate_random_filename():
    """Gera um nome de arquivo aleatório"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=16))
    return f"/workspace/config_{random_string}.conf"

def render_template(template_content, variables):
    """Renderiza o template substituindo as variáveis"""
    content = template_content
    for key, value in variables.items():
        # Substitui <%= @variavel %> por seu valor correspondente
        content = content.replace(f'<%= @{key} %>', str(value))
    return content

# Variáveis que seriam usadas no template Chef
template_variables = {
    'database_host': 'localhost',
    'database_port': 5432,
    'app_name': 'MyApplication',
    'log_level': 'info'
}

# Lendo o template ERB
template_file = Path('/workspace/chef_config/templates/app_config.erb')
template_content = template_file.read_text()

# Renderizando o template com as variáveis
generated_config = render_template(template_content, template_variables)

# Gerando um nome aleatório para o arquivo de saída
random_filename = generate_random_filename()

# Escrevendo o conteúdo gerado no arquivo com nome aleatório
with open(random_filename, 'w') as f:
    f.write(generated_config)

print(f"Arquivo de configuração gerado com sucesso: {random_filename}")
print("Conteúdo gerado:")
print(generated_config)