-- Tabela Lua com métodos e metatables
-- Nome do arquivo: lua_class_f2be0820e08c03f99d89b1e2dab9456b.lua

-- Definição da "classe" Pessoa
Pessoa = {}
Pessoa.__index = Pessoa

-- Construtor
function Pessoa:novo(nome, idade)
    local instancia = setmetatable({}, Pessoa)
    instancia.nome = nome
    instancia.idade = idade
    return instancia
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
function Pessoa:setIdade(novaIdade)
    self.idade = novaIdade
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
local p1 = Pessoa:novo("João", 25)
local p2 = Pessoa:novo("Maria", 16)

print(p1:apresentar())
print("É maior de idade?", p1:isMaiorDeIdade() and "Sim" or "Não")

print(p2:apresentar())
print("É maior de idade?", p2:isMaiorDeIdade() and "Sim" ou "Não")

-- Modificando a idade
p2:setIdade(18)
print("\nApós fazer aniversário:")
print(p2:apresentar())
print("É maior de idade?", p2:isMaiorDeIdade() and "Sim" ou "Não")
