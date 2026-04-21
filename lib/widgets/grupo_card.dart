import 'package:flutter/material.dart';
import '../models/grupo_model.dart';
import '../models/jogo_model.dart';
import 'jogo_card.dart';

class GrupoCard extends StatelessWidget {
  final GrupoModel grupo;
  final Function(JogoModel) onJogoTap;

  const GrupoCard({Key? key, required this.grupo, required this.onJogoTap})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ExpansionTile(
        leading: _buildLeadingIcon(),
        title: Text(
          grupo.nome,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        children: [
          _buildTabelaClassificacao(),
          const Divider(),
          _buildListaJogos(),
        ],
      ),
    );
  }

  Widget _buildLeadingIcon() {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF006847), Color(0xFF002664), Color(0xFFFF0000)],
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Text(
          grupo.nome.substring(6),
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    );
  }

  Widget _buildTabelaClassificacao() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: SizedBox(
        width: 680,
        child: DataTable(
          columnSpacing: 8,
          columns: const [
            DataColumn(label: Text('Pos', style: TextStyle(fontSize: 12))),
            DataColumn(label: Text('Seleção', style: TextStyle(fontSize: 12))),
            DataColumn(label: Text('Pts', style: TextStyle(fontSize: 12))),
            DataColumn(label: Text('J', style: TextStyle(fontSize: 12))),
            DataColumn(label: Text('V', style: TextStyle(fontSize: 12))),
            DataColumn(label: Text('E', style: TextStyle(fontSize: 12))),
            DataColumn(label: Text('D', style: TextStyle(fontSize: 12))),
            DataColumn(label: Text('GP', style: TextStyle(fontSize: 12))),
            DataColumn(label: Text('GC', style: TextStyle(fontSize: 12))),
            DataColumn(label: Text('SG', style: TextStyle(fontSize: 12))),
          ],
          rows: grupo.timesOrdenados.asMap().entries.map((entry) {
            int idx = entry.key + 1;
            var time = entry.value;
            return DataRow(
              cells: [
                DataCell(Text('$idx°', style: const TextStyle(fontSize: 12))),
                DataCell(
                  SizedBox(
                    width: 130,
                    child: Row(
                      children: [
                        Text(
                          time.bandeira,
                          style: const TextStyle(fontSize: 16),
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            time.pais,
                            style: const TextStyle(fontSize: 12),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                DataCell(
                  Text(
                    time.pontos.toString(),
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                DataCell(
                  Text(
                    time.jogosRealizados.toString(),
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
                DataCell(
                  Text(
                    time.vitorias.toString(),
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
                DataCell(
                  Text(
                    time.empates.toString(),
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
                DataCell(
                  Text(
                    time.derrotas.toString(),
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
                DataCell(
                  Text(
                    time.golsPro.toString(),
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
                DataCell(
                  Text(
                    time.golsContra.toString(),
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
                DataCell(
                  Text(
                    time.saldoGols.toString(),
                    style: TextStyle(
                      fontSize: 12,
                      color: time.saldoGols >= 0 ? Colors.green : Colors.red,
                    ),
                  ),
                ),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildListaJogos() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Jogos do Grupo (Clique para definir o placar)',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          ...grupo.jogosDoGrupo.map(
            (jogo) => JogoCard(jogo: jogo, onTap: () => onJogoTap(jogo)),
          ),
        ],
      ),
    );
  }
}
