import 'package:flutter/material.dart';
import '../models/jogo_model.dart';

class JogoCard extends StatelessWidget {
  final JogoModel jogo;
  final VoidCallback onTap;

  const JogoCard({Key? key, required this.jogo, required this.onTap})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: jogo.isFinalizado
              ? Colors.green.shade50
              : Colors.orange.shade50,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: jogo.isFinalizado ? Colors.green : Colors.orange,
          ),
        ),
        child: Row(
          children: [
            // TIME DA ESQUERDA
            Expanded(
              child: Row(
                children: [
                  Text(
                    jogo.time1.bandeira,
                    style: const TextStyle(fontSize: 20),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    // <-- ADICIONADO
                    child: Text(
                      jogo.time1.pais,
                      style: const TextStyle(fontWeight: FontWeight.w500),
                      overflow: TextOverflow.ellipsis, // <-- ADICIONADO
                      maxLines: 1, // <-- ADICIONADO
                    ),
                  ),
                ],
              ),
            ),
            // PLACAR
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: jogo.isFinalizado ? Colors.green : Colors.orange,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                jogo.placar,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            // TIME DA DIREITA
            const SizedBox(width: 8),
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Expanded(
                    // <-- ADICIONADO
                    child: Text(
                      jogo.time2.pais,
                      style: const TextStyle(fontWeight: FontWeight.w500),
                      textAlign: TextAlign.end,
                      overflow: TextOverflow.ellipsis, // <-- ADICIONADO
                      maxLines: 1, // <-- ADICIONADO
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    jogo.time2.bandeira,
                    style: const TextStyle(fontSize: 20),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
