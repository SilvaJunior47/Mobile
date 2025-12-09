class Product {
  final int? id;
  final String nome;
  final String descricao;
  final double preco;

  Product({
    this.id,
    required this.nome,
    required this.descricao,
    required this.preco,
  });

  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'],
      nome: map['nome'],
      descricao: map['descricao'],
      preco: map['preco'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "nome": nome,
      "descricao": descricao,
      "preco": preco,
    };
  }

  Product copyWith({int? id}) {
    return Product(
      id: id ?? this.id,
      nome: nome,
      descricao: descricao,
      preco: preco,
    );
  }
}
