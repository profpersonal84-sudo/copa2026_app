import 'package:flutter/material.dart';
import '../models/grupo_model.dart';
import '../models/jogo_model.dart';
import '../services/calculadora_service.dart';
import '../services/simulador_service.dart';
import '../widgets/grupo_card.dart';

class TabelaJogosScreen extends StatefulWidget {
  final List<GrupoModel> grupos;
  final VoidCallback onPontuacaoAtualizada;

  const TabelaJogosScreen({
    super.key,
    required this.grupos,
    required this.onPontuacaoAtualizada,
  });

  @override
  State<TabelaJogosScreen> createState() => _TabelaJogosScreenState();
}

class _TabelaJogosScreenState extends State<TabelaJogosScreen> {
  late CalculadoraService _calculadora;
  late SimuladorService _simulador;

  @override
  void initState() {
    super.initState();
    _calculadora = CalculadoraService();
    _simulador = SimuladorService();
  }

  void _simularTodosJogos() {
    setState(() {
      for (var grupo in widget.grupos) {
        for (var jogo in grupo.jogos) {
          if (!jogo.isFinalizado) {
            _simulador.simularJogo(jogo);
          }
        }
      }
      _calculadora.recalcularTodosGrupos(widget.grupos);
    });
    widget.onPontuacaoAtualizada();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Todos os jogos da fase de grupos foram simulados!'),
      ),
    );
  }

  void _abrirDialogPlacar(JogoModel jogo) {
    final gols1Controller = TextEditingController(
      text: jogo.gols1?.toString() ?? '',
    );
    final gols2Controller = TextEditingController(
      text: jogo.gols2?.toString() ?? '',
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Definir Placar: ${jogo.time1.pais} vs ${jogo.time2.pais}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildPlacarRow(
              jogo.time1.bandeira,
              jogo.time1.pais,
              gols1Controller,
            ),
            const SizedBox(height: 20),
            _buildPlacarRow(
              jogo.time2.bandeira,
              jogo.time2.pais,
              gols2Controller,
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
              final gols1 = int.tryParse(gols1Controller.text);
              final gols2 = int.tryParse(gols2Controller.text);

              if (gols1 != null && gols2 != null && gols1 >= 0 && gols2 >= 0) {
                setState(() {
                  jogo.definirPlacar(gols1, gols2);
                  _calculadora.recalcularTodosGrupos(widget.grupos);
                });
                widget.onPontuacaoAtualizada();
                Navigator.pop(context);

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Placar registrado: ${jogo.time1.pais} $gols1 x $gols2 ${jogo.time2.pais}',
                    ),
                  ),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Digite valores válidos (0 ou mais)!'),
                  ),
                );
              }
            },
            child: const Text('Salvar'),
          ),
        ],
      ),
    );
  }

  Widget _buildPlacarRow(
    String bandeira,
    String pais,
    TextEditingController controller,
  ) {
    return Row(
      children: [
        Text(bandeira, style: const TextStyle(fontSize: 32)),
        const SizedBox(width: 10),
        Expanded(child: Text(pais, style: const TextStyle(fontSize: 16))),
        SizedBox(
          width: 70,
          child: TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            textAlign: TextAlign.center,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Gols',
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: ElevatedButton.icon(
              onPressed: _simularTodosJogos,
              icon: const Icon(Icons.shuffle),
              label: const Text('SIMULAR TODOS OS JOGOS'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 12),
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 45),
              ),
            ),
          ),
          Expanded(
            child: ListView(
              children: widget.grupos
                  .map(
                    (grupo) =>
                        GrupoCard(grupo: grupo, onJogoTap: _abrirDialogPlacar),
                  )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}
