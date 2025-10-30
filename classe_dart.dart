class Pessoa {
  String nome;
  int idade;
  String? email;

  // Construtor padrão
  Pessoa(this.nome, this.idade, {this.email});

  // Construtor nomeado
  Pessoa.comNomeIdade(this.nome, this.idade);

  // Outro construtor nomeado
  Pessoa.vazio()
      : nome = '',
        idade = 0,
        email = '';

  @override
  String toString() {
    return 'Pessoa(nome: $nome, idade: $idade, email: $email)';
  }
}

void main() {
  // Usando o construtor nomeado
  var pessoa1 = Pessoa.comNomeIdade('João', 25);
  print(pessoa1);

  // Usando o construtor padrão
  var pessoa2 = Pessoa('Maria', 30, email: 'maria@example.com');
  print(pessoa2);

  // Usando outro construtor nomeado
  var pessoa3 = Pessoa.vazio();
  print(pessoa3);
}