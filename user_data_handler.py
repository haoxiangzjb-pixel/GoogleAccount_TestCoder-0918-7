import json
import random
import string
from datetime import datetime


def generate_random_filename(extension=".json"):
    """Gera um nome de arquivo aleatório."""
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    random_chars = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"user_data_{timestamp}_{random_chars}{extension}"


def save_user_data(user_data, directory="./", extension=".json"):
    """
    Manipula um dicionário de dados de usuário e salva em um arquivo com nome aleatório.
    
    Args:
        user_data (dict): Dicionário contendo os dados do usuário.
        directory (str): Diretório onde o arquivo será salvo (padrão: diretório atual).
        extension (str): Extensão do arquivo (padrão: .json).
    
    Returns:
        str: Caminho completo do arquivo salvo.
    
    Raises:
        TypeError: Se user_data não for um dicionário.
        ValueError: Se user_data estiver vazio.
    """
    # Validação dos dados de entrada
    if not isinstance(user_data, dict):
        raise TypeError("user_data deve ser um dicionário.")
    
    if not user_data:
        raise ValueError("user_data não pode estar vazio.")
    
    # Processamento opcional dos dados (exemplo: adicionar metadata)
    processed_data = {
        "user_info": user_data,
        "metadata": {
            "created_at": datetime.now().isoformat(),
            "version": "1.0"
        }
    }
    
    # Gerar nome aleatório para o arquivo
    filename = generate_random_filename(extension)
    filepath = f"{directory}/{filename}" if directory != "./" else filename
    
    # Salvar os dados no arquivo
    try:
        with open(filepath, 'w', encoding='utf-8') as f:
            json.dump(processed_data, f, indent=4, ensure_ascii=False)
        print(f"Dados salvos com sucesso em: {filepath}")
        return filepath
    except IOError as e:
        print(f"Erro ao salvar o arquivo: {e}")
        raise


# Exemplo de uso
if __name__ == "__main__":
    # Criar dados de exemplo
    usuario = {
        "nome": "João Silva",
        "email": "joao.silva@email.com",
        "idade": 30,
        "cidade": "São Paulo",
        "ativo": True
    }
    
    # Salvar os dados
    arquivo_salvo = save_user_data(usuario)
    print(f"Arquivo criado: {arquivo_salvo}")
