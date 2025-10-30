// Script gerado com nome aleatório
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
