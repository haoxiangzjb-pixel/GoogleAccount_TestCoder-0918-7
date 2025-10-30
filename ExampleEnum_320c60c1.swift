// Enum com casos associados em Swift
enum Resultado<T> {
    case sucesso(T)
    case falha(String)
    case carregando(Bool)
    case aviso(String, Int) // mensagem e código
}

// Exemplo de uso
let resultado1 = Resultado.sucesso("Operação concluída com sucesso")
let resultado2 = Resultado.falha("Erro de conexão")
let resultado3 = Resultado.carregando(true)
let resultado4 = Resultado.aviso("Limite excedido", 403)

// Função para demonstrar o uso do switch com o enum
func descreverResultado<T>(_ resultado: Resultado<T>) -> String {
    switch resultado {
    case .sucesso(let valor):
        return "Sucesso com valor: \(valor)"
    case .falha(let mensagem):
        return "Falha: \(mensagem)"
    case .carregando(let estado):
        return estado ? "Carregando..." : "Não está carregando"
    case .aviso(let mensagem, let codigo):
        return "Aviso: \(mensagem), código: \(codigo)"
    }
}

// Testando a função
print(descreverResultado(resultado1))
print(descreverResultado(resultado2))
print(descreverResultado(resultado3))
print(descreverResultado(resultado4))