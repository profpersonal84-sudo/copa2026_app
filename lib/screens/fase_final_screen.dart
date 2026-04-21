import 'package:flutter/material.dart';
import '../models/grupo_model.dart';
import '../models/jogo_model.dart';
import '../models/time_model.dart';
import '../services/simulador_service.dart';
import '../widgets/fase_card.dart';

class FaseFinalScreen extends StatefulWidget {
  final List<GrupoModel> grupos;
  final VoidCallback onResetarFase;

  const FaseFinalScreen({
    super.key,
    required this.grupos,
    required this.onResetarFase,
  });

  @override
  State<FaseFinalScreen> createState() => _FaseFinalScreenState();
}

class _FaseFinalScreenState extends State<FaseFinalScreen> {
  late SimuladorService _simulador;

  bool faseEliminatoriaIniciada = false;
  List<TimeModel> classificadosOitavas = [];
  List<JogoModel> jogosOitavas = [];
  List<TimeModel> vencedoresOitavas = [];
  List<JogoModel> jogosQuartas = [];
  List<TimeModel> vencedoresQuartas = [];
  List<JogoModel> jogosSemis = [];
  List<TimeModel> vencedoresSemis = [];
  JogoModel? jogoFinal;
  String? campeao;
  String faseAtual = 'grupos';

  @override
  void initState() {
    super.initState();
    _simulador = SimuladorService();
  }

  bool _todosJogosGruposFinalizados() {
    for (var grupo in widget.grupos) {
      for (var jogo in grupo.jogos) {
        if (!jogo.isFinalizado) return false;
      }
    }
    return true;
  }

  void _iniciarFaseEliminatoria() {
    if (!_todosJogosGruposFinalizados()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Complete todos os jogos da fase de grupos primeiro!'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    _gerarClassificadosOitavas();
    _gerarChaveamentoOitavas();

    setState(() {
      faseEliminatoriaIniciada = true;
      faseAtual = 'oitavas';
    });
  }

  void _gerarClassificadosOitavas() {
    classificadosOitavas.clear();

    // Primeiros e segundos lugares de cada grupo
    for (var grupo in widget.grupos) {
      var ordenados = grupo.timesOrdenados;
      if (ordenados.length >= 2) {
        classificadosOitavas.add(ordenados[0]); // 1º lugar
        classificadosOitavas.add(ordenados[1]); // 2º lugar
      }
    }

    // Melhores terceiros lugares
    var melhoresTerceiros = _simulador.selecionarMelhoresTerceiros(
      widget.grupos,
    );
    classificadosOitavas.addAll(melhoresTerceiros);
  }

  void _gerarChaveamentoOitavas() {
    jogosOitavas.clear();

    if (classificadosOitavas.length != 32) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Erro: ${classificadosOitavas.length} classificados, necessário 32. Verifique todos os jogos!',
          ),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Chaveamento: 1º vs 32º, 2º vs 31º, etc.
    for (int i = 0; i < 16; i++) {
      jogosOitavas.add(
        JogoModel(
          grupo: 'Oitavas',
          time1: classificadosOitavas[i],
          time2: classificadosOitavas[31 - i],
        ),
      );
    }
  }

  void _simularOitavas() {
    if (jogosOitavas.isEmpty) return;
    vencedoresOitavas.clear();

    for (var jogo in jogosOitavas) {
      var vencedor = _simulador.simularPartidaEliminatoria(
        jogo.time1,
        jogo.time2,
      );
      jogo.definirPlacar(
        vencedor == jogo.time1 ? 2 : 1,
        vencedor == jogo.time2 ? 2 : 1,
      );
      vencedoresOitavas.add(vencedor);
    }

    _gerarJogosQuartas();
    setState(() {
      faseAtual = 'quartas';
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Oitavas de Final simuladas!')),
    );
  }

  void _gerarJogosQuartas() {
    jogosQuartas.clear();
    for (int i = 0; i < vencedoresOitavas.length; i += 2) {
      if (i + 1 < vencedoresOitavas.length) {
        jogosQuartas.add(
          JogoModel(
            grupo: 'Quartas',
            time1: vencedoresOitavas[i],
            time2: vencedoresOitavas[i + 1],
          ),
        );
      }
    }
  }

  void _simularQuartas() {
    if (jogosQuartas.isEmpty) return;
    vencedoresQuartas.clear();

    for (var jogo in jogosQuartas) {
      var vencedor = _simulador.simularPartidaEliminatoria(
        jogo.time1,
        jogo.time2,
      );
      jogo.definirPlacar(
        vencedor == jogo.time1 ? 2 : 1,
        vencedor == jogo.time2 ? 2 : 1,
      );
      vencedoresQuartas.add(vencedor);
    }

    _gerarJogosSemis();
    setState(() {
      faseAtual = 'semi';
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Quartas de Final simuladas!')),
    );
  }

  void _gerarJogosSemis() {
    jogosSemis.clear();
    for (int i = 0; i < vencedoresQuartas.length; i += 2) {
      if (i + 1 < vencedoresQuartas.length) {
        jogosSemis.add(
          JogoModel(
            grupo: 'Semi',
            time1: vencedoresQuartas[i],
            time2: vencedoresQuartas[i + 1],
          ),
        );
      }
    }
  }

  void _simularSemis() {
    if (jogosSemis.isEmpty) return;
    vencedoresSemis.clear();

    for (var jogo in jogosSemis) {
      var vencedor = _simulador.simularPartidaEliminatoria(
        jogo.time1,
        jogo.time2,
      );
      jogo.definirPlacar(
        vencedor == jogo.time1 ? 2 : 1,
        vencedor == jogo.time2 ? 2 : 1,
      );
      vencedoresSemis.add(vencedor);
    }

    if (vencedoresSemis.length >= 2) {
      jogoFinal = JogoModel(
        grupo: 'Final',
        time1: vencedoresSemis[0],
        time2: vencedoresSemis[1],
      );
    }

    setState(() {
      faseAtual = 'final';
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Semi Final simulada!')));
  }

  void _simularFinal() {
    if (jogoFinal == null) return;

    var vencedor = _simulador.simularPartidaEliminatoria(
      jogoFinal!.time1,
      jogoFinal!.time2,
    );
    jogoFinal!.definirPlacar(
      vencedor == jogoFinal!.time1 ? 2 : 1,
      vencedor == jogoFinal!.time2 ? 2 : 1,
    );

    setState(() {
      campeao = vencedor.pais;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('🏆 $campeao é o CAMPEÃO da Copa 2026! 🏆'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _resetarFaseEliminatoria() {
    setState(() {
      faseEliminatoriaIniciada = false;
      classificadosOitavas.clear();
      jogosOitavas.clear();
      vencedoresOitavas.clear();
      jogosQuartas.clear();
      vencedoresQuartas.clear();
      jogosSemis.clear();
      vencedoresSemis.clear();
      jogoFinal = null;
      campeao = null;
      faseAtual = 'grupos';
    });
    widget.onResetarFase();
  }

  Widget _buildClassificadosWidget() {
    if (classificadosOitavas.isEmpty) return const SizedBox.shrink();

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ExpansionTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.blue,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Center(
            child: Icon(Icons.emoji_events, color: Colors.white, size: 20),
          ),
        ),
        title: const Text(
          'Classificados para as Oitavas de Final',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: classificadosOitavas
                .map(
                  (time) => Chip(
                    avatar: Text(
                      time.bandeira,
                      style: const TextStyle(fontSize: 18),
                    ),
                    label: Text(time.pais),
                    backgroundColor: Colors.green.shade100,
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _buildCampeaoWidget() {
    if (campeao == null) return const SizedBox.shrink();

    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Colors.amber, Colors.orange]),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          const Text(
            '🏆 CAMPEÃO 🏆',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            campeao!,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            'Copa do Mundo 2026',
            style: TextStyle(
              color: Colors.white.withOpacity(0.9),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          if (!faseEliminatoriaIniciada)
            Padding(
              padding: const EdgeInsets.all(16),
              child: ElevatedButton.icon(
                onPressed: _iniciarFaseEliminatoria,
                icon: const Icon(Icons.play_arrow),
                label: const Text('INICIAR FASE ELIMINATÓRIA'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  minimumSize: const Size(double.infinity, 50),
                ),
              ),
            ),

          if (faseEliminatoriaIniciada && classificadosOitavas.isNotEmpty)
            _buildClassificadosWidget(),

          if (jogosOitavas.isNotEmpty)
            FaseCard(
              titulo: 'Oitavas de Final',
              jogos: jogosOitavas,
              mostrarBotao:
                  faseAtual == 'oitavas' &&
                  jogosOitavas.any((j) => !j.isFinalizado),
              botaoTexto: 'SIMULAR OITAVAS DE FINAL',
              onBotaoPressed: _simularOitavas,
            ),

          if (jogosQuartas.isNotEmpty)
            FaseCard(
              titulo: 'Quartas de Final',
              jogos: jogosQuartas,
              mostrarBotao:
                  faseAtual == 'quartas' &&
                  jogosQuartas.any((j) => !j.isFinalizado),
              botaoTexto: 'SIMULAR QUARTAS DE FINAL',
              onBotaoPressed: _simularQuartas,
            ),

          if (jogosSemis.isNotEmpty)
            FaseCard(
              titulo: 'Semi Final',
              jogos: jogosSemis,
              mostrarBotao:
                  faseAtual == 'semi' && jogosSemis.any((j) => !j.isFinalizado),
              botaoTexto: 'SIMULAR SEMI FINAL',
              onBotaoPressed: _simularSemis,
            ),

          if (jogoFinal != null)
            FaseCard(
              titulo: 'FINAL',
              jogos: [jogoFinal!],
              mostrarBotao:
                  faseAtual == 'final' && jogoFinal!.status != 'finalizado',
              botaoTexto: 'SIMULAR FINAL - COROAR CAMPEÃO!',
              onBotaoPressed: _simularFinal,
            ),

          _buildCampeaoWidget(),

          if (faseEliminatoriaIniciada)
            Padding(
              padding: const EdgeInsets.all(16),
              child: OutlinedButton.icon(
                onPressed: _resetarFaseEliminatoria,
                icon: const Icon(Icons.refresh),
                label: const Text('RESETAR FASE ELIMINATÓRIA'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  foregroundColor: Colors.red,
                  side: const BorderSide(color: Colors.red),
                ),
              ),
            ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
