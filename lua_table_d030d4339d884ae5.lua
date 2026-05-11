-- Tabela Lua com métodos usando metatables

-- Definindo a classe Pessoa
Pessoa = {}
Pessoa.__index = Pessoa

-- Construtor
function Pessoa:novo(nome, idade)
    local self = setmetatable({}, Pessoa)
    self.nome = nome
    self.idade = idade
    return self
end

-- Método para obter o nome
function Pessoa:getNome()
    return self.nome
end

-- Método para obter a idade
function Pessoa:getIdade()
    return self.idade
end

-- Método para definir a idade
function Pessoa:setIdade(idade)
    self.idade = idade
end

-- Método para apresentar a pessoa
function Pessoa:apresentar()
    return string.format("Olá, meu nome é %s e tenho %d anos.", self.nome, self.idade)
end

-- Método para verificar se é maior de idade
function Pessoa:isMaiorDeIdade()
    return self.idade >= 18
end

-- Exemplo de uso
local pessoa1 = Pessoa:novo("João", 25)
local pessoa2 = Pessoa:novo("Maria", 16)

print(pessoa1:apresentar())
print("É maior de idade? " .. tostring(pessoa1:isMaiorDeIdade()))

print(pessoa2:apresentar())
print("É maior de idade? " .. tostring(pessoa2:isMaiorDeIdade()))

pessoa2:setIdade(18)
print("Após fazer aniversário:")
print("É maior de idade? " .. tostring(pessoa2:isMaiorDeIdade()))
