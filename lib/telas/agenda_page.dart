
import 'package:flutter/material.dart';

// Modelo de cada tarefa.
class Tarefa {
  final String titulo;
  final String horario;
  final DateTime data;
  bool concluida;

  Tarefa({
    required this.titulo,
    required this.horario,
    required this.data,
    this.concluida = false,
  });
}

class AgendaPage extends StatefulWidget {
  const AgendaPage({super.key});

  @override
  State<AgendaPage> createState() => _AgendaPageState();
}

class _AgendaPageState extends State<AgendaPage> {
  // Data selecionada e mês exibido.
  DateTime dataSelecionada = DateUtils.dateOnly(DateTime.now());

  late DateTime mesExibido = DateTime(
    dataSelecionada.year,
    dataSelecionada.month,
  );

  // Lista de tarefas durante a execução.
  final List<Tarefa> tarefas = [];

  final List<String> meses = [
    'Janeiro', 'Fevereiro', 'Março', 'Abril',
    'Maio', 'Junho', 'Julho', 'Agosto',
    'Setembro', 'Outubro', 'Novembro', 'Dezembro',
  ];

  final List<String> diasSemana = [
    'D', 'S', 'T', 'Q', 'Q', 'S', 'S',
  ];

  // Cores da identidade visual.
  final Color roxo = const Color(0xFF8065A8);
  final Color roxoEscuro = const Color(0xFF594B70);
  final Color lavanda = const Color(0xFFECE4F7);
  final Color fundo = const Color(0xFFF8F5FC);
  final Color textoSuave = const Color(0xFF9589A5);

  // Compara datas sem considerar o horário.
  bool mesmaData(DateTime a, DateTime b) {
    return a.year == b.year &&
        a.month == b.month &&
        a.day == b.day;
  }

  // Retorna as tarefas do dia selecionado.
  List<Tarefa> get tarefasDoDia {
    final lista = tarefas
        .where((tarefa) => mesmaData(tarefa.data, dataSelecionada))
        .toList();

    // Pendentes primeiro, depois concluídas, ambas em ordem alfabética.
    lista.sort((a, b) {
      if (a.concluida != b.concluida) {
        return a.concluida ? 1 : -1;
      }

      return a.titulo.toLowerCase().compareTo(
        b.titulo.toLowerCase(),
      );
    });

    return lista;
  }

  // Verifica se existe tarefa em determinada data.
  bool possuiTarefa(DateTime data) {
    return tarefas.any(
          (tarefa) => mesmaData(tarefa.data, data),
    );
  }

  // Altera o mês exibido no calendário.
  void mudarMes(int quantidade) {
    setState(() {
      mesExibido = DateTime(
        mesExibido.year,
        mesExibido.month + quantidade,
      );

      // Ao mudar de mês, seleciona o primeiro dia.
      dataSelecionada = DateTime(
        mesExibido.year,
        mesExibido.month,
        1,
      );
    });
  }

  // Abre o formulário e recebe a tarefa somente após fechar o diálogo.
  Future<void> adicionarTarefa() async {
    final novaTarefa = await showDialog<Tarefa>(
      context: context,
      builder: (_) => _NovaTarefaDialog(
        data: dataSelecionada,
        roxo: roxo,
        roxoEscuro: roxoEscuro,
      ),
    );

    // Atualiza a agenda depois que o diálogo foi encerrado.
    if (!mounted || novaTarefa == null) return;

    setState(() {
      tarefas.add(novaTarefa);
    });
  }

  // Marca ou desmarca uma tarefa como concluída.
  void alternarConclusao(Tarefa tarefa) {
    setState(() {
      tarefa.concluida = !tarefa.concluida;
    });
  }

  // Remove uma tarefa da lista.
  void removerTarefa(Tarefa tarefa) {
    setState(() {
      tarefas.remove(tarefa);
    });
  }

  // Monta o calendário mensal.
  Widget construirCalendario() {
    final primeiroDia = DateTime(
      mesExibido.year,
      mesExibido.month,
      1,
    );

    // Domingo é o primeiro dia da semana.
    final deslocamento = primeiroDia.weekday % 7;

    final totalDias = DateTime(
      mesExibido.year,
      mesExibido.month + 1,
      0,
    ).day;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                // Cabeçalho do calendário.
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${meses[mesExibido.month - 1]} ${mesExibido.year}',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: roxoEscuro,
                      ),
                    ),
                    Row(
                      children: [
                        IconButton(
                          onPressed: () => mudarMes(-1),
                          icon: const Icon(Icons.chevron_left_rounded),
                          color: roxo,
                          tooltip: 'Mês anterior',
                          visualDensity: VisualDensity.compact,
                        ),
                        IconButton(
                          onPressed: () => mudarMes(1),
                          icon: const Icon(Icons.chevron_right_rounded),
                          color: roxo,
                          tooltip: 'Próximo mês',
                          visualDensity: VisualDensity.compact,
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                // Dias da semana.
                Row(
                  children: diasSemana.map((dia) {
                    return Expanded(
                      child: Center(
                        child: Text(
                          dia,
                          style: TextStyle(
                            color: textoSuave,
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),

                const SizedBox(height: 8),

                // Grade com os dias do mês.
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: 42,
                  gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 7,
                    childAspectRatio: 1.65,
                    crossAxisSpacing: 3,
                    mainAxisSpacing: 3,
                  ),
                  itemBuilder: (context, index) {
                    final numeroDia = index - deslocamento + 1;

                    // Espaços vazios antes e depois do mês.
                    if (numeroDia < 1 || numeroDia > totalDias) {
                      return const SizedBox.shrink();
                    }

                    final data = DateTime(
                      mesExibido.year,
                      mesExibido.month,
                      numeroDia,
                    );

                    final selecionado = mesmaData(
                      data,
                      dataSelecionada,
                    );

                    final hoje = mesmaData(
                      data,
                      DateTime.now(),
                    );

                    final temTarefa = possuiTarefa(data);

                    return InkWell(
                      borderRadius: BorderRadius.circular(10),
                      onTap: () {
                        setState(() {
                          dataSelecionada = data;
                        });
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: selecionado
                              ? roxo
                              : hoje
                              ? lavanda
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(10),
                          border: hoje && !selecionado
                              ? Border.all(
                            color: roxo.withValues(alpha: 0.35),
                          )
                              : null,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '$numeroDia',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: selecionado || hoje
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                                color: selecionado
                                    ? Colors.white
                                    : roxoEscuro,
                              ),
                            ),

                            // Pontinho indica que o dia possui tarefa.
                            const SizedBox(height: 2),
                            Container(
                              height: 4,
                              width: 4,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: temTarefa
                                    ? selecionado
                                    ? Colors.white
                                    : roxo
                                    : Colors.transparent,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Monta o cartão de cada tarefa.
  Widget construirCartaoTarefa(Tarefa tarefa) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 8,
        ),
        child: Row(
          children: [
            // Controle de conclusão.
            Checkbox(
              value: tarefa.concluida,
              onChanged: (_) => alternarConclusao(tarefa),
            ),

            const SizedBox(width: 4),

            // Nome e horário da tarefa.
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tarefa.titulo,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: tarefa.concluida
                          ? textoSuave
                          : roxoEscuro,
                      decoration: tarefa.concluida
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(
                        Icons.access_time_rounded,
                        size: 14,
                        color: textoSuave,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        tarefa.horario,
                        style: TextStyle(
                          fontSize: 12,
                          color: textoSuave,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Exclui a tarefa.
            IconButton(
              onPressed: () => removerTarefa(tarefa),
              icon: const Icon(Icons.delete_outline_rounded),
              color: const Color(0xFFB78A9D),
              tooltip: 'Excluir tarefa',
            ),
          ],
        ),
      ),
    );
  }

  // Monta a lista de tarefas do dia.
  Widget construirListaTarefas() {
    if (tarefasDoDia.isEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
          vertical: 28,
          horizontal: 16,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          children: [
            Icon(
              Icons.nights_stay_outlined,
              size: 34,
              color: const Color(0xFFB5A4D0),
            ),
            const SizedBox(height: 10),
            Text(
              'Nenhuma missão por enquanto 🌙',
              style: TextStyle(
                color: roxoEscuro,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              'Espaço livre na sua galáxia!',
              style: TextStyle(
                color: textoSuave,
                fontSize: 12,
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      children: tarefasDoDia
          .map(construirCartaoTarefa)
          .toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final dataFormatada =
        '${dataSelecionada.day} de ${meses[dataSelecionada.month - 1]}';

    return Scaffold(
      backgroundColor: fundo,

      // Cabeçalho do aplicativo.
      appBar: AppBar(
        title: const Text(
          'Minha Agenda ✨',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF594B70),
          ),
        ),
        backgroundColor: fundo,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Saudação inicial.
              Text(
                'Olá, viajante cósmico! 🌙',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  color: roxoEscuro,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                'Sua galáxia está pronta para novas aventuras.',
                style: TextStyle(
                  fontSize: 13,
                  color: textoSuave,
                ),
              ),

              const SizedBox(height: 22),

              construirCalendario(),

              const SizedBox(height: 24),

              // Título da lista de tarefas.
              Row(
                children: [
                  Icon(
                    Icons.auto_awesome_rounded,
                    size: 19,
                    color: roxo,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Sua órbita: $dataFormatada',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: roxoEscuro,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              construirListaTarefas(),
            ],
          ),
        ),
      ),

      // Botão para adicionar uma nova tarefa.
      floatingActionButton: FloatingActionButton.extended(
        onPressed: adicionarTarefa,
        backgroundColor: roxo,
        foregroundColor: Colors.white,
        elevation: 3,
        icon: const Icon(Icons.add_rounded),
        label: const Text(
            'Nova missão 🌙',
          style: TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

// Formulário independente para criar uma tarefa.
class _NovaTarefaDialog extends StatefulWidget {
  final DateTime data;
  final Color roxo;
  final Color roxoEscuro;

  const _NovaTarefaDialog({
    required this.data,
    required this.roxo,
    required this.roxoEscuro,
  });

  @override
  State<_NovaTarefaDialog> createState() => _NovaTarefaDialogState();
}

class _NovaTarefaDialogState extends State<_NovaTarefaDialog> {
  final TextEditingController tituloController = TextEditingController();

  TimeOfDay horarioSelecionado = TimeOfDay.now();
  String? mensagemErro;

  @override
  void dispose() {
    // Libera o controlador ao fechar o formulário.
    tituloController.dispose();
    super.dispose();
  }

  // Abre o seletor de horário.
  Future<void> selecionarHorario() async {
    final horario = await showTimePicker(
      context: context,
      initialTime: horarioSelecionado,
    );

    if (!mounted || horario == null) return;

    setState(() {
      horarioSelecionado = horario;
    });
  }

  // Valida e retorna a nova tarefa para a agenda.
  void salvarTarefa() {
    final titulo = tituloController.text.trim();

    if (titulo.isEmpty) {
      setState(() {
        mensagemErro = 'Digite o nome da tarefa.';
      });
      return;
    }

    final novaTarefa = Tarefa(
      titulo: titulo,
      horario: horarioSelecionado.format(context),
      data: widget.data,
    );

    // Retorna a tarefa sem atualizar a tela principal aqui.
    Navigator.of(context).pop(novaTarefa);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        'Nova missão 🌙',
        style: TextStyle(
          color: widget.roxoEscuro,
          fontWeight: FontWeight.bold,
        ),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: tituloController,
            autofocus: true,
            textCapitalization: TextCapitalization.sentences,
            onChanged: (_) {
              if (mensagemErro != null) {
                setState(() {
                  mensagemErro = null;
                });
              }
            },
            decoration: InputDecoration(
              labelText: 'Nome da tarefa',
              hintText: 'Ex.: Estudar Flutter',
              prefixIcon: const Icon(Icons.edit_outlined),
              errorText: mensagemErro,
            ),
          ),

          const SizedBox(height: 18),

          // Permite escolher o horário da tarefa.
          OutlinedButton.icon(
            onPressed: selecionarHorario,
            icon: const Icon(Icons.access_time_rounded),
            label: Text(
              'Horário: ${horarioSelecionado.format(context)}',
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancelar'),
        ),
        ElevatedButton(
          onPressed: salvarTarefa,
          child: const Text('Adicionar'),
        ),
      ],
    );
  }
}
