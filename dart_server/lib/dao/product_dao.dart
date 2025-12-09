import 'package:dart_server/infra/mysql_db_configuration.dart';
import 'package:dart_server/models/product.dart';

class ProductDAO {
  final MySqlDBConfiguration _db;

  ProductDAO(this._db);

  Future<List<Product>> findAll() async {
    final conn = await _db.openConnection();
    final results = await conn.query('SELECT * FROM produtos');
    await conn.close();

    return results.map((r) {
      return Product(
        id: r['id'],
        nome: r['nome'],
        descricao: r['descricao'],
        preco: r['preco'],
      );
    }).toList();
  }

  Future<Product?> findById(int id) async {
    final conn = await _db.openConnection();
    final results =
        await conn.query('SELECT * FROM produtos WHERE id = ?', [id]);
    await conn.close();

    if (results.isEmpty) return null;

    final r = results.first;

    return Product(
      id: r['id'],
      nome: r['nome'],
      descricao: r['descricao'],
      preco: r['preco'],
    );
  }

  Future<bool> create(Product p) async {
    final conn = await _db.openConnection();
    await conn.query(
      'INSERT INTO produtos (nome, descricao, preco) VALUES (?, ?, ?)',
      [p.nome, p.descricao, p.preco],
    );
    await conn.close();
    return true;
  }

  Future<bool> update(Product p) async {
    final conn = await _db.openConnection();
    await conn.query(
      'UPDATE produtos SET nome=?, descricao=?, preco=? WHERE id=?',
      [p.nome, p.descricao, p.preco, p.id],
    );
    await conn.close();
    return true;
  }

  Future<bool> delete(int id) async {
    final conn = await _db.openConnection();
    await conn.query('DELETE FROM produtos WHERE id = ?', [id]);
    await conn.close();
    return true;
  }
}
