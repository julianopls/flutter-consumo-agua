import 'package:flutter/material.dart';

class RegistroAgua {
  final String data;
  final double quantidadeEmMl;
  final double pesoAtualKg;

  RegistroAgua({
    required this.data,
    required this.quantidadeEmMl,
    required this.pesoAtualKg,
  });

  // Cálculo da meta diária: 35ml por kg corporal
  double get metaMl => pesoAtualKg * 35;

  // Cálculo da porcentagem da meta
  double get porcentagemAtingida => (quantidadeEmMl / metaMl) * 100;
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<RegistroAgua> _registros = [];

  void _abrirFormulario() {
    final dataController = TextEditingController();
    final mlController = TextEditingController();
    final pesoController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Novo Registro'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: dataController,
              decoration: const InputDecoration(labelText: 'Data (ex: 19/08)'),
            ),
            TextField(
              controller: mlController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Quantidade (ml)'),
            ),
            TextField(
              controller: pesoController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Peso atual (kg)'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              final data = dataController.text;
              final ml = double.tryParse(mlController.text) ?? 0;
              final peso = double.tryParse(pesoController.text) ?? 0;

              if (data.isNotEmpty && ml > 0 && peso > 0) {
                setState(() {
                  _registros.add(RegistroAgua(
                    data: data,
                    quantidadeEmMl: ml,
                    pesoAtualKg: peso,
                  ));
                });
                Navigator.pop(context);
              }
            },
            child: const Text('Salvar'),
          ),
        ],
      ),
    );
  }

  void _removerRegistro(int index) {
    setState(() {
      _registros.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Bebi água'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: _abrirFormulario,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: _registros.isEmpty
            ? const Center(child: Text('Nenhum registro cadastrado.'))
            : GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.9,
                ),
                itemCount: _registros.length,
                itemBuilder: (context, index) {
                  final item = _registros[index];
                  final porcentagem = item.porcentagemAtingida.toStringAsFixed(0);

                  return Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Stack(
                      children: [
                        Positioned(
                          top: 4,
                          right: 4,
                          child: IconButton(
                            icon: const Icon(Icons.close),
                            onPressed: () => _removerRegistro(index),
                          ),
                        ),
                        Center(
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  item.data,
                                  style: const TextStyle(fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(height: 6),
                                Text('${item.quantidadeEmMl.toInt()} / ${item.metaMl.toInt()} ml'),
                                Text('${item.pesoAtualKg} kg'),
                                const SizedBox(height: 8),
                                Text(
                                  '$porcentagem%',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: item.porcentagemAtingida >= 100
                                        ? Colors.green
                                        : Colors.blue,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
      ),
    );
  }
}