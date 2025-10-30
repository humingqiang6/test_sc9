// Script para manipular o DOM e alterar o texto de um elemento
function manipulateDOM() {
    // Seleciona um elemento pelo ID (você pode alterar conforme necessário)
    const element = document.getElementById('target-element');
    
    if (element) {
        // Altera o texto do elemento
        element.textContent = 'Texto alterado via script DOM!';
        
        // Também pode alterar outros atributos
        element.style.color = 'blue';
        element.style.fontWeight = 'bold';
    } else {
        console.log('Elemento com ID "target-element" não encontrado.');
    }
}

// Gera um nome de arquivo aleatório
function generateRandomFileName(extension = '.js') {
    const characters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let result = '';
    const charactersLength = characters.length;
    
    // Gera uma string aleatória de 10 caracteres
    for (let i = 0; i < 10; i++) {
        result += characters.charAt(Math.floor(Math.random() * charactersLength));
    }
    
    return result + extension;
}

// Função para salvar o script com nome aleatório
function saveScriptWithRandomName() {
    const randomFileName = generateRandomFileName('.js');
    
    // O conteúdo do script (excluindo esta parte de salvamento se for um script completo)
    const scriptContent = `
// Script gerado com nome aleatório
function manipulateDOM() {
    const element = document.getElementById('target-element');
    
    if (element) {
        element.textContent = 'Texto alterado via script DOM!';
        element.style.color = 'blue';
        element.style.fontWeight = 'bold';
    } else {
        console.log('Elemento com ID "target-element" não encontrado.');
    }
}

// Executa a função quando o DOM estiver carregado
document.addEventListener('DOMContentLoaded', manipulateDOM);
    `;
    
    console.log('Nome do arquivo gerado: ' + randomFileName);
    console.log('Conteúdo do script:');
    console.log(scriptContent);
    
    // Em um ambiente Node.js, você poderia salvar o arquivo assim:
    /*
    const fs = require('fs');
    fs.writeFileSync(randomFileName, scriptContent);
    console.log('Script salvo como: ' + randomFileName);
    */
}

// Executa a manipulação do DOM quando o conteúdo da página estiver carregado
document.addEventListener('DOMContentLoaded', manipulateDOM);

// Gera e exibe um nome de arquivo aleatório
console.log('Nome de arquivo aleatório gerado: ' + generateRandomFileName());