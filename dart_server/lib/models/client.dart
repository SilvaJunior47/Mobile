class Client {
  final int? id;
  final String nome;
  final String sobrenome;
  final String email;
  final int idade;
  final String foto;

  Client({
    this.id,
    required this.nome,
    required this.sobrenome,
    required this.email,
    required this.idade,
    required this.foto,
  });

  factory Client.fromMap(Map<String, dynamic> map) {
    return Client(
      id: map['id'],
      nome: map['nome'],
      sobrenome: map['sobrenome'],
      email: map['email'],
      idade: map['idade'],
      foto: map['foto'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "nome": nome,
      "sobrenome": sobrenome,
      "email": email,
      "idade": idade,
      "foto": foto,
    };
  }

  Client copyWith({int? id}) {
    return Client(
      id: id ?? this.id,
      nome: nome,
      sobrenome: sobrenome,
      email: email,
      idade: idade,
      foto: foto,
    );
  }
}
