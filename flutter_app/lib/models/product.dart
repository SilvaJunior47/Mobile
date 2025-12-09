class Product {
  int? id;
  String nome;
  String descricao;
  double preco;
  DateTime dataAtualizado;

  Product({
    this.id,
    required this.nome,
    required this.descricao,
    required this.preco,
    DateTime? dataAtualizado,
  }) : dataAtualizado = dataAtualizado ?? DateTime.now();

  factory Product.fromMap(Map<String, dynamic> m) {
    DateTime parsed;
    if (m['data_atualizado'] == null) {
      parsed = DateTime.now();
    } else {
      try {
        parsed = DateTime.parse(m['data_atualizado'].toString());
      } catch (_) {
        parsed = DateTime.now();
      }
    }

    return Product(
      id: m['id'] is int
          ? m['id']
          : (m['id'] != null ? int.parse(m['id'].toString()) : null),
      nome: m['nome'] ?? '',
      descricao: m['descricao'] ?? '',
      preco: m['preco'] is double
          ? m['preco']
          : double.parse(m['preco'].toString()),
      dataAtualizado: parsed,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'nome': nome,
        'descricao': descricao,
        'preco': preco,
        'data_atualizado': dataAtualizado.toIso8601String(),
      };
}
