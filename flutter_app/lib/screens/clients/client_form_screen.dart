import 'package:flutter/material.dart';
import '../../models/client.dart';
import '../../services/client_service.dart';
import '../../widgets/custom_textfield.dart';
import '../../widgets/header_nav.dart';

class ClientFormScreen extends StatefulWidget {
  final Client? client;
  const ClientFormScreen({super.key, this.client});

  @override
  State<ClientFormScreen> createState() => _ClientFormScreenState();
}

class _ClientFormScreenState extends State<ClientFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final nome = TextEditingController();
  final sobrenome = TextEditingController();
  final email = TextEditingController();
  final idade = TextEditingController();
  final foto = TextEditingController();

  final service = ClientService();
  bool saving = false;

  @override
  void initState() {
    super.initState();
    if (widget.client != null) {
      final c = widget.client!;
      nome.text = c.nome;
      sobrenome.text = c.sobrenome;
      email.text = c.email;
      idade.text = c.idade.toString();
      foto.text = c.foto;
    }
  }

  Future<void> save() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => saving = true);

    final c = Client(
      id: widget.client?.id,
      nome: nome.text.trim(),
      sobrenome: sobrenome.text.trim(),
      email: email.text.trim(),
      idade: int.tryParse(idade.text.trim()) ?? 0,
      foto: foto.text.trim(),
    );

    final ok = widget.client == null
        ? await service.create(c)
        : await service.update(c);

    if (!mounted) return;

    setState(() => saving = false);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(ok ? 'Salvo com sucesso!' : 'Erro ao salvar')),
    );

    if (ok) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: HeaderNav(
        title: widget.client == null ? "Novo Cliente" : "Editar Cliente",
        onBack: () => Navigator.pop(context),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              CustomTextField(
                controller: nome,
                label: "Nome",
                validator: (v) =>
                    (v ?? '').isEmpty ? 'Campo obrigatório' : null,
              ),
              const SizedBox(height: 12),
              CustomTextField(
                controller: sobrenome,
                label: "Sobrenome",
                validator: (v) =>
                    (v ?? '').isEmpty ? 'Campo obrigatório' : null,
              ),
              const SizedBox(height: 12),
              CustomTextField(
                controller: email,
                label: "Email",
                keyboardType: TextInputType.emailAddress,
                validator: (v) {
                  final s = v ?? '';
                  if (s.isEmpty) return 'Campo obrigatório';
                  if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(s)) {
                    return 'E-mail inválido';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              CustomTextField(
                controller: idade,
                label: "Idade",
                keyboardType: TextInputType.number,
                validator: (v) {
                  final s = v ?? '';
                  if (s.isEmpty) return 'Campo obrigatório';
                  final n = int.tryParse(s);
                  if (n == null || n <= 0) return 'Idade inválida';
                  return null;
                },
              ),
              const SizedBox(height: 12),
              CustomTextField(
                controller: foto,
                label: "URL da Foto (opcional)",
              ),
              const SizedBox(height: 20),
              saving
                  ? const Center(child: CircularProgressIndicator())
                  : ElevatedButton(
                      onPressed: save,
                      child: const Text("SALVAR"),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
