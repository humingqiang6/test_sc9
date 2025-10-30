// Teste do script DOM com JSDOM
const { JSDOM } = require('jsdom');

// Configura o ambiente DOM
const dom = new JSDOM('<!DOCTYPE html><html><body><p id="meu-elemento">Texto original</p></body></html>');
global.document = dom.window.document;

// Carrega o script criado
const fs = require('fs');
const scriptContent = fs.readFileSync('/workspace/script-g4v3pck0.js', 'utf8');
eval(scriptContent);

// Executa a função para alterar o texto
alterarTextoDoElemento('#meu-elemento', 'Novo texto definido via JavaScript');

// Exibe o resultado
console.log('Conteúdo do elemento após alteração:', document.querySelector('#meu-elemento').textContent);