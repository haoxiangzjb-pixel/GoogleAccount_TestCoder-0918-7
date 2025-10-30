import xml.etree.ElementTree as ET
import random
import string
from datetime import datetime

def add_metadata_attributes(xml_content):
    """
    Adiciona atributos de metadados a elementos XML
    """
    # Parse do XML
    root = ET.fromstring(xml_content)
    
    # Adiciona atributos de metadados a cada elemento
    for element in root.iter():
        # Adiciona um ID único
        element.set('id', ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)))
        
        # Adiciona timestamp de modificação
        element.set('timestamp', datetime.now().isoformat())
        
        # Adiciona atributo de versão
        element.set('version', '1.0')
        
        # Adiciona atributo de origem
        element.set('source', 'auto-generated')
    
    return root

def generate_random_filename(extension='xml'):
    """
    Gera um nome de arquivo aleatório
    """
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=12))
    return f"{random_name}.{extension}"

def main():
    # Exemplo de conteúdo XML
    sample_xml = """<?xml version="1.0" encoding="UTF-8"?>
<root>
    <item>
        <name>Produto A</name>
        <value>100</value>
    </item>
    <item>
        <name>Produto B</name>
        <value>200</value>
    </item>
</root>"""
    
    # Adiciona metadados ao XML
    modified_root = add_metadata_attributes(sample_xml)
    
    # Gera nome de arquivo aleatório
    filename = generate_random_filename('xml')
    
    # Salva o XML modificado
    tree = ET.ElementTree(modified_root)
    tree.write(filename, encoding='utf-8', xml_declaration=True)
    
    print(f"XML com metadados salvo em: {filename}")
    
    # Mostra o conteúdo do XML modificado
    ET.indent(modified_root, space="  ", level=0)  # Para melhor formatação (Python 3.9+)
    print("\nConteúdo do XML modificado:")
    print(ET.tostring(modified_root, encoding='unicode'))

if __name__ == "__main__":
    main()