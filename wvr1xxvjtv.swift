// Enum Swift com casos associados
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
let resultado1 = Resultado.sucesso("Operação concluída com sucesso!")
let resultado2 = Resultado.falha("Erro de conexão")
let resultado3 = Resultado.carregando(Progresso(atual: 50, total: 100))

// Switch para lidar com os diferentes casos
func processar(resultado: Resultado<String>) {
    switch resultado {
    case .sucesso(let valor):
        print("Sucesso: \(valor)")
    case .falha(let mensagem):
        print("Falha: \(mensagem)")
    case .carregando(let progresso):
        if let prog = progresso {
            print("Carregando: \(prog.atual)/\(prog.total)")
        } else {
            print("Carregando...")
        }
    }
}

// Testando o exemplo
processar(resultado: resultado1)
processar(resultado: resultado2)
processar(resultado: .carregando(nil))