import json
import random
import string
from datetime import datetime
from typing import Dict, Any


def salvar_dados_usuario(dados_usuario: Dict[str, Any]) -> str:
    """
    Manipula um dicionário com dados de usuário e salva em um arquivo com nome aleatório.
    
    Args:
        dados_usuario: Dicionário contendo os dados do usuário
        
    Returns:
        str: Nome do arquivo criado
    """
    # Gera um nome de arquivo aleatório
    caracteres = string.ascii_lowercase + string.digits
    nome_aleatorio = ''.join(random.choices(caracteres, k=10))
    nome_arquivo = f"usuario_{nome_aleatorio}.json"
    
    # Prepara os dados para salvamento
    dados_para_salvar = {
        "dados_usuario": dados_usuario,
        "metadata": {
            "data_criacao": datetime.now().isoformat(),
            "versao": "1.0"
        }
    }
    
    # Salva os dados em formato JSON
    with open(nome_arquivo, 'w', encoding='utf-8') as arquivo:
        json.dump(dados_para_salvar, arquivo, indent=2, ensure_ascii=False)
    
    return nome_arquivo


# Exemplo de uso
if __name__ == "__main__":
    # Dados de exemplo
    usuario = {
        "nome": "João Silva",
        "email": "joao.silva@email.com",
        "idade": 30,
        "cidade": "São Paulo",
        "ativo": True
    }
    
    # Salvar os dados
    arquivo_criado = salvar_dados_usuario(usuario)
    print(f"Dados salvos no arquivo: {arquivo_criado}")
