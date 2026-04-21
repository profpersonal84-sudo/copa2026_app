import 'package:flutter/material.dart';
import '../models/jogo_model.dart';

class FaseCard extends StatelessWidget {
  final String titulo;
  final List<JogoModel> jogos;
  final bool mostrarBotao;
  final String botaoTexto;
  final VoidCallback? onBotaoPressed;

  const FaseCard({
    Key? key,
    required this.titulo,
    required this.jogos,
    this.mostrarBotao = false,
    this.botaoTexto = '',
    this.onBotaoPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (jogos.isEmpty && !mostrarBotao) return const SizedBox.shrink();

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ExpansionTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.green,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Center(
            child: Icon(Icons.sports_soccer, color: Colors.white, size: 20),
          ),
        ),
        title: Text(
          titulo,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        children: [
          ...jogos.map((jogo) => _buildJogoItem(jogo)),
          if (mostrarBotao && onBotaoPressed != null)
            Padding(
              padding: const EdgeInsets.all(12),
              child: ElevatedButton(
                onPressed: onBotaoPressed,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 45),
                ),
                child: Text(botaoTexto),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildJogoItem(JogoModel jogo) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    Text(
                      jogo.time1.bandeira,
                      style: const TextStyle(fontSize: 24),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        jogo.time1.pais,
                        style: const TextStyle(fontWeight: FontWeight.w500),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: jogo.isFinalizado ? Colors.green : Colors.orange,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  jogo.isFinalizado
                      ? '${jogo.gols1} x ${jogo.gols2}'
                      : 'Pendente',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Text(
                        jogo.time2.pais,
                        style: const TextStyle(fontWeight: FontWeight.w500),
                        textAlign: TextAlign.end,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      jogo.time2.bandeira,
                      style: const TextStyle(fontSize: 24),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (jogo.isFinalizado && jogo.vencedor != null)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                '✅ Vencedor: ${jogo.vencedor!.bandeira} ${jogo.vencedor!.pais}',
                style: const TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
