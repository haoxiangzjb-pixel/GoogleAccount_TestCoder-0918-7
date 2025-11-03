# Classe base
class Animal
  def initialize(nome)
    @nome = nome
  end

  def fazer_som
    "O animal faz um som"
  end

  def nome
    @nome
  end
end

# Classe derivada que herda de Animal
class Cachorro < Animal
  def initialize(nome, raca)
    super(nome)  # Chama o construtor da classe pai
    @raca = raca
  end

  # Sobrescrita do método fazer_som
  def fazer_som
    "O #{@nome} late: Au au!"
  end

  def raca
    @raca
  end
end

# Exemplo de uso
puts "=== Exemplo de Herança e Sobrescrita em Ruby ==="
puts

# Criando instâncias
animal_generico = Animal.new("Bicho")
cachorro = Cachorro.new("Rex", "Labrador")

# Demonstrando herança e sobrescrita
puts animal_generico.fazer_som  # Método original da classe Animal
puts cachorro.fazer_som         # Método sobrescrito na classe Cachorro
puts "Raça do cachorro: #{cachorro.raca}"