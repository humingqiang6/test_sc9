// Script para manipular o DOM e alterar o texto de um elemento
function alterarTextoDoElemento(seletor, novoTexto) {
    // Encontra o elemento pelo seletor
    const elemento = document.querySelector(seletor);
    
    // Verifica se o elemento existe
    if (elemento) {
        // Altera o texto do elemento
        elemento.textContent = novoTexto;
        console.log(`Texto alterado com sucesso para: ${novoTexto}`);
    } else {
        console.log(`Elemento com seletor "${seletor}" não encontrado.`);
    }
}

// Exemplo de uso:
// alterarTextoDoElemento('#meu-elemento', 'Novo texto definido via JavaScript');

// Exportar a função para uso em outros contextos, se necessário
if (typeof module !== 'undefined' && module.exports) {
    module.exports = { alterarTextoDoElemento };
}