import 'package:flutter/material.dart';
import '../../models/product.dart';
import '../../services/product_service.dart';
import '../../widgets/custom_textfield.dart';
import '../../widgets/header_nav.dart';

class ProductFormScreen extends StatefulWidget {
  final Product? product;
  const ProductFormScreen({super.key, this.product});

  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final nome = TextEditingController();
  final descricao = TextEditingController();
  final preco = TextEditingController();
  final service = ProductService();
  bool saving = false;

  @override
  void initState() {
    super.initState();
    if (widget.product != null) {
      nome.text = widget.product!.nome;
      descricao.text = widget.product!.descricao;
      preco.text = widget.product!.preco.toString();
    }
  }

  Future<void> save() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => saving = true);

    final p = Product(
      id: widget.product?.id,
      nome: nome.text.trim(),
      descricao: descricao.text.trim(),
      preco: double.tryParse(preco.text.replaceAll(',', '.')) ?? 0,
    );

    final ok = widget.product == null
        ? await service.create(p)
        : await service.update(p);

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
        title: widget.product == null ? "Novo Produto" : "Editar Produto",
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
                controller: descricao,
                label: "Descrição",
                validator: (v) =>
                    (v ?? '').isEmpty ? 'Campo obrigatório' : null,
              ),
              const SizedBox(height: 12),
              CustomTextField(
                controller: preco,
                label: "Preço",
                keyboardType: TextInputType.number,
                validator: (v) {
                  final s = v ?? '';
                  if (s.isEmpty) return 'Campo obrigatório';
                  final n = double.tryParse(s.replaceAll(',', '.'));
                  if (n == null || n <= 0) return 'Preço inválido';
                  return null;
                },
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
