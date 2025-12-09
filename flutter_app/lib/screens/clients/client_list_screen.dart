import 'package:flutter/material.dart';
import '../../models/client.dart';
import '../../services/client_service.dart';
import 'client_form_screen.dart';
import '../../widgets/header_nav.dart';

class ClientListScreen extends StatefulWidget {
  const ClientListScreen({super.key});

  @override
  State<ClientListScreen> createState() => _ClientListScreenState();
}

class _ClientListScreenState extends State<ClientListScreen> {
  final service = ClientService();
  List<Client> clients = [];
  bool loading = false;

  Future<void> load() async {
    setState(() => loading = true);
    clients = await service.fetchAll();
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

    final msg = ok ? 'Removido' : 'Erro ao remover';
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));

    load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
          HeaderNav(title: "Clientes", onBack: () => Navigator.pop(context)),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ClientFormScreen()),
          );

          if (!mounted) return; // ← correção
          load();
        },
        child: const Icon(Icons.add),
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: load,
              child: clients.isEmpty
                  ? ListView(
                      children: const [
                        SizedBox(height: 120),
                        Center(child: Text("Nenhum cliente encontrado."))
                      ],
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.all(12),
                      itemBuilder: (_, i) {
                        final c = clients[i];
                        return ListTile(
                          leading: CircleAvatar(
                            backgroundImage:
                                c.foto.isNotEmpty ? NetworkImage(c.foto) : null,
                            child: c.foto.isEmpty
                                ? const Icon(Icons.person)
                                : null,
                          ),
                          title: Text("${c.nome} ${c.sobrenome}"),
                          subtitle: Text("${c.email} • ${c.idade} anos"),
                          onTap: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => ClientFormScreen(client: c),
                              ),
                            );

                            if (!mounted) return; // ← correção
                            load();
                          },
                          trailing: IconButton(
                            icon: const Icon(Icons.delete),
                            onPressed: () async {
                              final confirm = await showDialog<bool>(
                                context: context,
                                builder: (_) => AlertDialog(
                                  title: const Text("Confirmar"),
                                  content: const Text(
                                      "Deseja remover este cliente?"),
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
                                if (!mounted) return; // ← correção
                                remove(c.id!);
                              }
                            },
                          ),
                        );
                      },
                      separatorBuilder: (_, __) => const Divider(),
                      itemCount: clients.length,
                    ),
            ),
    );
  }
}
