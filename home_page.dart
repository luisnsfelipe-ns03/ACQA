import 'package:flutter/material.dart';

class Tarefa {
  String titulo;
  bool concluida;

  Tarefa({required this.titulo, this.concluida = false});
}

class HomePage extends StatefulWidget {
  final String nomeUsuario;

  HomePage({required this.nomeUsuario});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  DateTime _dataSelecionada = DateTime.now();

  // Mapa: data (dia/mes/ano) -> lista de tarefas deste dia
  final Map<String, List<Tarefa>> _tarefasPorDia = {};

  String _formataData(DateTime data) {
    return "${data.day}/${data.month}/${data.year}";
  }

  List<Tarefa> _getListaDoDia() {
    final chave = _formataData(_dataSelecionada);
    _tarefasPorDia.putIfAbsent(chave, () => []);
    final lista = _tarefasPorDia[chave]!;

    // pendentes primeiro, depois concluídas, tudo em ordem alfabética
    lista.sort((a, b) {
      if (a.concluida && !b.concluida) return 1;
      if (!a.concluida && b.concluida) return -1;
      return a.titulo.toLowerCase().compareTo(b.titulo.toLowerCase());
    });

    return lista;
  }

  void _adicionarTarefa() {
    final TextEditingController controller = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Nova tarefa'),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(
              labelText: 'Digite a tarefa',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar'),
            ),
            TextButton(
              onPressed: () {
                final texto = controller.text.trim();
                if (texto.isNotEmpty) {
                  setState(() {
                    _getListaDoDia().add(Tarefa(titulo: texto));
                  });
                }
                Navigator.pop(context);
              },
              child: const Text('Salvar'),
            ),
          ],
        );
      },
    );
  }

  void _removerTarefa(int index) {
    setState(() {
      _getListaDoDia().removeAt(index);
    });
  }

  void _alterarConclusao(bool? valor, int index) {
    setState(() {
      _getListaDoDia()[index].concluida = valor ?? false;
    });
  }

  @override
  Widget build(BuildContext context) {
    const Color azulBebe = Color(0xFFB3E5FC);
    const Color roxo = Color(0xFF7E57C2);

    final listaHoje = _getListaDoDia();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Minhas Tarefas Diárias'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _adicionarTarefa,
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: azulBebe,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Olá, ${widget.nomeUsuario}!",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: roxo,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "Dia selecionado: ${_formataData(_dataSelecionada)}",
                  style: const TextStyle(fontSize: 14),
                ),
              ],
            ),
          ),

          // Calendário
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Card(
              child: CalendarDatePicker(
                initialDate: _dataSelecionada,
                firstDate: DateTime(2020),
                lastDate: DateTime(2100),
                onDateChanged: (novaData) {
                  setState(() {
                    _dataSelecionada = novaData;
                  });
                },
              ),
            ),
          ),

          // Lista de tarefas do dia
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Card(
                child: Column(
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: const BoxDecoration(
                        color: roxo,
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(4),
                        ),
                      ),
                      child: const Text(
                        'Tarefas do dia',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    Expanded(
                      child: listaHoje.isEmpty
                          ? const Center(
                              child: Text(
                                'Nenhuma tarefa cadastrada.\nClique no botão + para adicionar.',
                                textAlign: TextAlign.center,
                              ),
                            )
                          : ListView.builder(
                              itemCount: listaHoje.length,
                              itemBuilder: (context, index) {
                                final tarefa = listaHoje[index];
                                return ListTile(
                                  leading: Checkbox(
                                    value: tarefa.concluida,
                                    onChanged: (valor) =>
                                        _alterarConclusao(valor, index),
                                    activeColor: roxo,
                                  ),
                                  title: Text(
                                    tarefa.titulo,
                                    style: TextStyle(
                                      decoration: tarefa.concluida
                                          ? TextDecoration.lineThrough
                                          : TextDecoration.none,
                                      color: tarefa.concluida
                                          ? Colors.grey
                                          : Colors.black,
                                    ),
                                  ),
                                  trailing: IconButton(
                                    icon: const Icon(Icons.delete),
                                    color: Colors.red,
                                    onPressed: () => _removerTarefa(index),
                                  ),
                                );
                              },
                            ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
