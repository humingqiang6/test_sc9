import Foundation

enum Resultado {
    case sucesso(Int, String)
    case erro(String, codigo: Int)
    case pendente
}

// Exemplo de uso:
let resultado1 = Resultado.sucesso(200, "Operação concluída")
let resultado2 = Resultado.erro("Falha na conexão", codigo: 500)
let resultado3 = Resultado.pendente

switch resultado1 {
case .sucesso(let valor, let mensagem):
    print("Sucesso: \(valor) - \(mensagem)")
case .erro(let descricao, let codigo):
    print("Erro: \(descricao) (Código: \(codigo))")
case .pendente:
    print("Aguardando...")
}
