class Client {
  int? id;
  String nome;
  String sobrenome;
  String email;
  int idade;
  String foto;

  Client({
    this.id,
    required this.nome,
    required this.sobrenome,
    required this.email,
    required this.idade,
    required this.foto,
  });

  factory Client.fromMap(Map<String, dynamic> m) {
    return Client(
      id: m['id'] is int
          ? m['id']
          : (m['id'] != null ? int.parse(m['id'].toString()) : null),
      nome: m['nome'] ?? '',
      sobrenome: m['sobrenome'] ?? '',
      email: m['email'] ?? '',
      idade: m['idade'] is int
          ? m['idade']
          : (m['idade'] != null ? int.parse(m['idade'].toString()) : 0),
      foto: m['foto'] ?? '',
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'nome': nome,
        'sobrenome': sobrenome,
        'email': email,
        'idade': idade,
        'foto': foto,
      };
}
