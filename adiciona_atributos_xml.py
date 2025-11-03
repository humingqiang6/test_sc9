import xml.etree.ElementTree as ET
import random
import string
from datetime import datetime

def adiciona_atributos_metadados(xml_content):
    """
    Adiciona atributos de metadados a elementos XML
    """
    # Parse do XML
    root = ET.fromstring(xml_content)
    
    # Adiciona atributos de metadados a todos os elementos
    for elem in root.iter():
        # Adiciona atributo com timestamp
        elem.set('data_criacao', datetime.now().isoformat())
        # Adiciona ID aleatório
        elem.set('id', ''.join(random.choices(string.ascii_letters + string.digits, k=8)))
        # Adiciona versão do elemento
        elem.set('versao', '1.0')
    
    return root

def gera_nome_aleatorio():
    """
    Gera um nome de arquivo aleatório
    """
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=6))
    return f"xml_com_atributos_{timestamp}_{random_string}.xml"

def main():
    # Exemplo de conteúdo XML
    xml_exemplo = """<?xml version="1.0" encoding="UTF-8"?>
<document>
    <header>
        <title>Exemplo de Documento</title>
        <author>João Silva</author>
    </header>
    <body>
        <section>
            <paragraph>Este é um parágrafo de exemplo.</paragraph>
            <paragraph>Outro parágrafo com mais informações.</paragraph>
        </section>
        <section>
            <paragraph>Seção adicional para demonstração.</paragraph>
        </section>
    </body>
</document>"""
    
    # Adiciona atributos de metadados
    root_com_atributos = adiciona_atributos_metadados(xml_exemplo)
    
    # Gera nome aleatório para o arquivo
    nome_arquivo = gera_nome_aleatorio()
    
    # Salva o XML com atributos em arquivo
    tree = ET.ElementTree(root_com_atributos)
    tree.write(nome_arquivo, encoding='utf-8', xml_declaration=True)
    
    print(f"XML com atributos de metadados salvo em: {nome_arquivo}")
    
    # Mostra o conteúdo do XML resultante
    print("\nConteúdo do XML com atributos de metadados:")
    ET.dump(root_com_atributos)

if __name__ == "__main__":
    main()