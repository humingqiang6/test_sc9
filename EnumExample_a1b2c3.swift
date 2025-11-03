// Enum com casos associados em Swift
enum Resultado<T> {
    case sucesso(T)
    case falha(String)
    case carregando(Progresso?)
}

struct Progresso {
    let atual: Int
    let total: Int
}

// Exemplo de uso
let resultado1: Resultado<String> = .sucesso("Operação concluída")
let resultado2: Resultado<Int> = .falha("Erro de conexão")
let resultado3: Resultado<Double> = .carregando(Progresso(atual: 50, total: 100))

// Switch para lidar com os diferentes casos
func lidarComResultado<T>(_ resultado: Resultado<T>) {
    switch resultado {
    case .sucesso(let valor):
        print("Sucesso com valor: \(valor)")
    case .falha(let mensagem):
        print("Falha: \(mensagem)")
    case .carregando(let progresso?):
        print("Carregando... \(progresso.atual)/\(progresso.total)")
    case .carregando(nil):
        print("Carregando...")
    }
}