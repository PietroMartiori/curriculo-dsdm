import 'package:flutter/material.dart';

void main() {
  runApp(const MeuCurriculoApp());
}

class MeuCurriculoApp extends StatelessWidget {
  const MeuCurriculoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'curriculo',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: const TelaHome(),
    );
  }
}

// --- MODELO DE DADOS ---
class CurriculoItem {
  String titulo;
  String periodo;
  String tipo;

  CurriculoItem({
    required this.titulo,
    required this.periodo,
    required this.tipo,
  });
}

// --- ESTADO GLOBAL ---
List<CurriculoItem> listaExperiencias = [
  CurriculoItem(titulo: "IBM", periodo: "2020-2025", tipo: "Dev"),
  CurriculoItem(titulo: "APPLE", periodo: "2015-2020", tipo: "Suporte"),
];
List<CurriculoItem> listaProjetos = [
  CurriculoItem(titulo: "PI-III", periodo: "2026-2026", tipo: "PO")
];
List<CurriculoItem> listaEscolaridade = [
  CurriculoItem(titulo: "IFC", periodo: "2024-2026", tipo: "Estudo")
];

// --- HOME ---
class TelaHome extends StatelessWidget {
  const TelaHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pietro Verzeletti Martiori'), centerTitle: true),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 60,
              backgroundImage: const AssetImage('image/perfil.jpeg'),
            ),
            const SizedBox(height: 30),
            _botaoMenu(context, 'Experiência', Icons.work, listaExperiencias),
            _botaoMenu(context, 'Projetos', Icons.code, listaProjetos),
            _botaoMenu(
              context,
              'Escolaridade',
              Icons.school,
              listaEscolaridade,
            ),
          ],
        ),
      ),
    );
  }

  Widget _botaoMenu(
    BuildContext context,
    String titulo,
    IconData icone,
    List<CurriculoItem> lista,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 40),
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size.fromHeight(50),
          foregroundColor: Colors.black,
        ),
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => TelaListagem(titulo: titulo, lista: lista),
          ),
        ),
        icon: Icon(icone),
        label: Text(titulo),
      ),
    );
  }
}

// --- TELAS DOS WIDGETS ---
class TelaListagem extends StatefulWidget {
  final String titulo;
  final List<CurriculoItem> lista;

  const TelaListagem({super.key, required this.titulo, required this.lista});

  @override
  State<TelaListagem> createState() => _TelaListagemState();
}

class _TelaListagemState extends State<TelaListagem> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.titulo)),
      body: widget.lista.isEmpty
          ? const Center(child: Text('Nenhum registro encontrado.'))
          : ListView.builder(
              itemCount: widget.lista.length,
              itemBuilder: (context, index) {
                final item = widget.lista[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 5,
                  ),
                  child: ListTile(
                    title: Text(item.titulo),
                    subtitle: Text('${item.periodo} • ${item.tipo}'),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        setState(() => widget.lista.removeAt(index));
                      },
                    ),
                  ),
                );
              },
            ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          final novoItem = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const TelaCadastro()),
          );
          if (novoItem != null) {
            setState(() => widget.lista.add(novoItem));
          }
        },
      ),
    );
  }
}

// --- CADASTRO ---
class TelaCadastro extends StatefulWidget {
  const TelaCadastro({super.key});

  @override
  State<TelaCadastro> createState() => _TelaCadastroState();
}

class _TelaCadastroState extends State<TelaCadastro> {
  final _tituloController = TextEditingController();
  final _periodoController = TextEditingController();
  final _tipoController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cadastro')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(
              controller: _tituloController,
              decoration: const InputDecoration(labelText: 'Título/Nome'),
            ),
            TextField(
              controller: _periodoController,
              decoration: const InputDecoration(
                labelText: 'Período (ex: 2020-2023)',
              ),
            ),
            TextField(
              controller: _tipoController,
              decoration: const InputDecoration(
                labelText: 'Tipo (Estudo, Projeto, etc)',
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                if (_tituloController.text.isNotEmpty) {
                  Navigator.pop(
                    context,
                    CurriculoItem(
                      titulo: _tituloController.text,
                      periodo: _periodoController.text,
                      tipo: _tipoController.text,
                    ),
                  );
                }
              },
              child: const Text('Salvar'),
            ),
          ],
        ),
      ),
    );
  }
}
