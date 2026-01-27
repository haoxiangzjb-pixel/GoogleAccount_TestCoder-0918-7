import xml.etree.ElementTree as ET
from xml.dom import minidom
import random
import string

def gerar_nome_aleatorio(tamanho=8):
    """Gera um nome de arquivo aleatório."""
    return ''.join(random.choices(string.ascii_lowercase + string.digits, k=tamanho)) + ".xml"

def criar_xml_com_metadados():
    """Cria um elemento XML com atributos de metadados."""
    # Criar elemento raiz
    root = ET.Element("root")
    
    # Adicionar elementos com metadados
    item1 = ET.SubElement(root, "item")
    item1.set("id", "1")
    item1.set("nome", "Produto A")
    item1.set("categoria", "Eletrônicos")
    item1.text = "Descrição do Produto A"
    
    item2 = ET.SubElement(root, "item")
    item2.set("id", "2")
    item2.set("nome", "Produto B")
    item2.set("categoria", "Livros")
    item2.text = "Descrição do Produto B"
    
    # Adicionar metadados ao elemento raiz
    root.set("data_criacao", "2026-01-28")
    root.set("versao", "1.0")
    
    return root

def salvar_xml(elemento, nome_arquivo):
    """Salva o elemento XML em um arquivo formatado."""
    # Converter para string com formatação
    rough_string = ET.tostring(elemento, encoding='utf-8', method='xml')
    reparsed = minidom.parseString(rough_string)
    pretty_xml = reparsed.toprettyxml(indent="  ")
    
    # Salvar no arquivo
    with open(nome_arquivo, 'w', encoding='utf-8') as f:
        f.write(pretty_xml)

if __name__ == "__main__":
    # Gerar nome aleatório
    nome_arquivo = gerar_nome_aleatorio()
    print(f"Arquivo a ser salvo: {nome_arquivo}")
    
    # Criar e salvar XML
    root = criar_xml_com_metadados()
    salvar_xml(root, nome_arquivo)
    print(f"XML salvo com sucesso!")
