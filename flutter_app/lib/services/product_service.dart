import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../models/product.dart';
import '../utils/api_url.dart';

class ProductService {
  final String base = "$apiBaseUrl/produtos/";

  Future<List<Product>> fetchAll() async {
    try {
      final resp = await http.get(Uri.parse(base));

      if (resp.statusCode == 200) {
        final List data = jsonDecode(resp.body);
        return data
            .map((e) => Product.fromMap(Map<String, dynamic>.from(e)))
            .toList();
      }
    } catch (e) {
      debugPrint("Erro em fetchAll: $e"); // ✔ permitido
    }
    return [];
  }

  Future<bool> create(Product p) async {
    try {
      p.dataAtualizado = DateTime.now();
      final body = jsonEncode(p.toMap());

      final resp = await http.post(
        Uri.parse(base),
        headers: {"Content-Type": "application/json"},
        body: body,
      );

      return resp.statusCode == 200 || resp.statusCode == 201;
    } catch (e) {
      debugPrint("Erro em create: $e"); // ✔ permitido
      return false;
    }
  }

  Future<bool> update(Product p) async {
    try {
      if (p.id == null) return false;

      p.dataAtualizado = DateTime.now();
      final body = jsonEncode(p.toMap());

      final resp = await http.put(
        Uri.parse("$base${p.id}"),
        headers: {"Content-Type": "application/json"},
        body: body,
      );

      return resp.statusCode == 200;
    } catch (e) {
      debugPrint("Erro em update: $e"); // ✔ permitido
      return false;
    }
  }

  Future<bool> delete(int id) async {
    try {
      final resp = await http.delete(Uri.parse("$base$id"));
      return resp.statusCode == 200;
    } catch (e) {
      debugPrint("Erro em delete: $e"); // ✔ permitido
      return false;
    }
  }
}
