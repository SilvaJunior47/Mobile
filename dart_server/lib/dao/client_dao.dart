import 'package:dart_server/infra/mysql_db_configuration.dart';
import 'package:dart_server/models/client.dart';

class ClientDAO {
  final MySqlDBConfiguration _db;

  ClientDAO(this._db);

  Future<List<Client>> findAll() async {
    final conn = await _db.openConnection();
    final results = await conn.query('SELECT * FROM clientes');
    await conn.close();

    return results.map((r) {
      return Client(
        id: r['id'],
        nome: r['nome'],
        sobrenome: r['sobrenome'],
        email: r['email'],
        idade: r['idade'],
        foto: r['foto'],
      );
    }).toList();
  }

  Future<Client?> findById(int id) async {
    final conn = await _db.openConnection();
    final results =
        await conn.query('SELECT * FROM clientes WHERE id = ?', [id]);
    await conn.close();

    if (results.isEmpty) return null;

    final r = results.first;

    return Client(
      id: r['id'],
      nome: r['nome'],
      sobrenome: r['sobrenome'],
      email: r['email'],
      idade: r['idade'],
      foto: r['foto'],
    );
  }

  Future<bool> create(Client c) async {
    final conn = await _db.openConnection();
    await conn.query(
      'INSERT INTO clientes (nome, sobrenome, email, idade, foto) VALUES (?, ?, ?, ?, ?)',
      [c.nome, c.sobrenome, c.email, c.idade, c.foto],
    );
    await conn.close();
    return true;
  }

  Future<bool> update(Client c) async {
    final conn = await _db.openConnection();
    await conn.query(
      'UPDATE clientes SET nome=?, sobrenome=?, email=?, idade=?, foto=? WHERE id=?',
      [c.nome, c.sobrenome, c.email, c.idade, c.foto, c.id],
    );
    await conn.close();
    return true;
  }

  Future<bool> delete(int id) async {
    final conn = await _db.openConnection();
    await conn.query('DELETE FROM clientes WHERE id = ?', [id]);
    await conn.close();
    return true;
  }
}
