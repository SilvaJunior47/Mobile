import 'package:flutter/material.dart';
import '../../models/product.dart';
import '../../services/product_service.dart';
import 'product_form_screen.dart';
import '../../widgets/header_nav.dart';
import 'package:intl/intl.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  final service = ProductService();
  List<Product> products = [];
  bool loading = false;

  Future<void> load() async {
    setState(() => loading = true);
    products = await service.fetchAll();
    if (!mounted) return;
    setState(() => loading = false);
  }

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> remove(int id) async {
    final ok = await service.delete(id);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(ok ? 'Removido' : 'Erro ao remover')),
    );

    load();
  }

  @override
  Widget build(BuildContext context) {
    final f = DateFormat('dd/MM/yyyy HH:mm');

    return Scaffold(
      appBar:
          HeaderNav(title: "Produtos", onBack: () => Navigator.pop(context)),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ProductFormScreen()),
          );

          if (!mounted) return; 
          load();
        },
        // O Ícone de Adição (Icons.add) é essencial para o Material Design
        child: const Icon(Icons.add),
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: load,
              child: products.isEmpty
                  ? ListView(children: const [
                      SizedBox(height: 120),
                      Center(child: Text("Nenhum produto."))
                    ])
                  : ListView.separated(
                      padding: const EdgeInsets.all(12),
                      itemCount: products.length,
                      separatorBuilder: (_, __) => const Divider(),
                      itemBuilder: (_, i) {
                        final p = products[i];
                        return ListTile(
                          title: Text(p.nome),
                          subtitle: Text(
                            "${p.descricao}\nR\$ ${p.preco.toStringAsFixed(2)}",
                          ),
                          isThreeLine: true,
                          // ⬇️ CORREÇÃO DE LAYOUT PARA O OVERFLOW ⬇️
                          trailing: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            // Garante que a coluna não se expanda desnecessariamente
                            mainAxisSize: MainAxisSize.min, 
                            children: [
                              // Reduzindo o tamanho da fonte para economizar espaço
                              Text(
                                f.format(p.dataAtualizado),
                                style: Theme.of(context).textTheme.bodySmall, 
                              ),
                              // Usando SizedBox para controlar o tamanho do IconButton
                              SizedBox(
                                height: 32, // Altura reduzida (Padrão é 48)
                                width: 32,
                                child: IconButton(
                                  // Removendo o padding interno que causava o estouro
                                  padding: EdgeInsets.zero, 
                                  // Ícone de exclusão
                                  icon: const Icon(Icons.delete, size: 20),
                                  onPressed: () async {
                                    final confirm = await showDialog<bool>(
                                      context: context,
                                      builder: (_) => AlertDialog(
                                        title: const Text("Confirmar"),
                                        content: const Text(
                                            "Remover este produto?"),
                                        actions: [
                                          TextButton(
                                              onPressed: () =>
                                                  Navigator.pop(context, false),
                                              child: const Text("Não")),
                                          TextButton(
                                              onPressed: () =>
                                                  Navigator.pop(context, true),
                                              child: const Text("Sim")),
                                        ],
                                      ),
                                    );

                                    if (confirm == true) {
                                      if (!mounted) return;
                                      remove(p.id!);
                                    }
                                  },
                                ),
                              ),
                            ],
                          ),
                          // ⬆️ FIM DA CORREÇÃO ⬆️
                          onTap: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    ProductFormScreen(product: p),
                              ),
                            );

                            if (!mounted) return;
                            load();
                          },
                        );
                      },
                    ),
            ),
    );
  }
}