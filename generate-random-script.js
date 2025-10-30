// Script para gerar um novo script JavaScript com nome aleatório que manipula o DOM
const fs = require('fs');
const path = require('path');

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

// Conteúdo do script que manipula o DOM
const domManipulationScript = `// Script gerado com nome aleatório
function manipulateDOM() {
    const element = document.getElementById('target-element');
    
    if (element) {
        element.textContent = 'Texto alterado via script DOM!';
        element.style.color = 'blue';
        element.style.fontWeight = 'bold';
        console.log('DOM manipulado com sucesso!');
    } else {
        console.log('Elemento com ID "target-element" não encontrado.');
    }
}

// Executa a função quando o DOM estiver carregado
document.addEventListener('DOMContentLoaded', manipulateDOM);
`;

// Gera um nome de arquivo aleatório
const randomFileName = generateRandomFileName('.js');

// Salva o script com o nome aleatório
fs.writeFileSync(randomFileName, domManipulationScript);

console.log(`Script de manipulação DOM salvo como: ${randomFileName}`);
console.log('Conteúdo do script:');
console.log(domManipulationScript);