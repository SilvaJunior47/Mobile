import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/client.dart';
import '../utils/api_url.dart';

class ClientService {
  final String base = "$apiBaseUrl/clientes/";

  Future<List<Client>> fetchAll() async {
    try {
      final resp = await http.get(Uri.parse(base));
      if (resp.statusCode == 200) {
        final List data = jsonDecode(resp.body);
        return data
            .map((e) => Client.fromMap(Map<String, dynamic>.from(e)))
            .toList();
      }
    } catch (e) {
      // debug
    }
    return [];
  }

  Future<bool> create(Client c) async {
    final body = jsonEncode(c.toMap());
    final resp = await http.post(Uri.parse(base),
        headers: {"Content-Type": "application/json"}, body: body);
    return resp.statusCode == 200 || resp.statusCode == 201;
  }

  Future<bool> update(Client c) async {
    if (c.id == null) return false;
    final body = jsonEncode(c.toMap());
    final resp = await http.put(Uri.parse("$base${c.id}"),
        headers: {"Content-Type": "application/json"}, body: body);
    return resp.statusCode == 200;
  }

  Future<bool> delete(int id) async {
    final resp = await http.delete(Uri.parse("$base$id"));
    return resp.statusCode == 200;
  }
}
