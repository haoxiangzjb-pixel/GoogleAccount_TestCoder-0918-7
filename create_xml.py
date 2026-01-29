import xml.etree.ElementTree as ET
from xml.dom import minidom
import random
import string

def gerar_nome_aleatorio(extensao='.xml'):
    """Gera um nome de arquivo aleatório."""
    caracteres = string.ascii_lowercase + string.digits
    nome = ''.join(random.choices(caracteres, k=10))
    return nome + extensao

def criar_xml_com_metadados():
    """Cria um elemento XML com atributos de metadados."""
    
    # Criar elemento raiz com metadados
    root = ET.Element("documento")
    root.set("id", "doc-001")
    root.set("versao", "1.0")
    root.set("data_criacao", "2026-01-29")
    root.set("autor", "Sistema")
    
    # Adicionar elemento com metadados
    conteudo = ET.SubElement(root, "conteudo")
    conteudo.set("tipo", "texto")
    conteudo.set("lingua", "pt-BR")
    
    # Adicionar texto ao conteúdo
    conteudo.text = "Este é um exemplo de documento XML com metadados."
    
    # Adicionar metadados adicionais como atributos
    metadata = ET.SubElement(root, "metadados")
    metadata.set("gerado_em", "2026-01-29T15:00:00")
    metadata.set("formato", "UTF-8")
    
    return root

def salvar_xml_pretty(element, filename):
    """Salva o XML com formatação legível."""
    rough_string = ET.tostring(element, encoding='unicode')
    reparsed = minidom.parseString(rough_string)
    
    with open(filename, 'w', encoding='utf-8') as f:
        f.write(reparsed.toprettyxml(indent="  "))

# Gerar nome aleatório
nome_arquivo = gerar_nome_aleatorio()

# Criar e salvar o XML
root = criar_xml_com_metadados()
salvar_xml_pretty(root, nome_arquivo)

print(f"Arquivo XML salvo como: {nome_arquivo}")
