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
    
    # Adiciona atributos de metadados a todos os elementos
    for element in root.iter():
        # Adiciona um ID único
        element.set('id', ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)))
        
        # Adiciona timestamp
        element.set('timestamp', datetime.now().isoformat())
        
        # Adiciona versão do metadado
        element.set('metadata_version', '1.0')
        
        # Adiciona fonte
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
        <name>Exemplo 1</name>
        <value>100</value>
    </item>
    <item>
        <name>Exemplo 2</name>
        <value>200</value>
    </item>
</root>"""
    
    # Adiciona atributos de metadados
    modified_root = add_metadata_attributes(sample_xml)
    
    # Gera nome de arquivo aleatório
    filename = generate_random_filename('xml')
    
    # Salva em arquivo
    tree = ET.ElementTree(modified_root)
    tree.write(filename, encoding='utf-8', xml_declaration=True)
    
    print(f"Arquivo XML com metadados salvo como: {filename}")
    
    # Mostra o conteúdo do arquivo
    with open(filename, 'r', encoding='utf-8') as f:
        print("\nConteúdo do arquivo:")
        print(f.read())

if __name__ == "__main__":
    main()