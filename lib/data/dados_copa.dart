import 'package:flutter/material.dart';
import '../models/time_model.dart';

class DadosCopa {
  static const Color canadaRed = Color(0xFFFF0000);
  static const Color mexicoGreen = Color(0xFF006847);
  static const Color usaBlue = Color(0xFF002664);

  static Map<String, List<TimeModel>> grupos = {
    'Grupo A': [
      TimeModel(pais: 'México', bandeira: '🇲🇽'),
      TimeModel(pais: 'África do Sul', bandeira: '🇿🇦'),
      TimeModel(pais: 'Coreia do Sul', bandeira: '🇰🇷'),
      TimeModel(pais: 'Dinamarca', bandeira: '🇩🇰'),
    ],
    'Grupo B': [
      TimeModel(pais: 'Canadá', bandeira: '🇨🇦'),
      TimeModel(pais: 'Itália', bandeira: '🇮🇹'),
      TimeModel(pais: 'Catar', bandeira: '🇶🇦'),
      TimeModel(pais: 'Suíça', bandeira: '🇨🇭'),
    ],
    'Grupo C': [
      TimeModel(pais: 'Brasil', bandeira: '🇧🇷'),
      TimeModel(pais: 'Marrocos', bandeira: '🇲🇦'),
      TimeModel(pais: 'Haiti', bandeira: '🇭🇹'),
      TimeModel(pais: 'Escócia', bandeira: '🏴'), // ALTERADO
    ],
    'Grupo D': [
      TimeModel(pais: 'EUA', bandeira: '🇺🇸'),
      TimeModel(pais: 'Paraguai', bandeira: '🇵🇾'),
      TimeModel(pais: 'Austrália', bandeira: '🇦🇺'),
      TimeModel(pais: 'Turquia', bandeira: '🇹🇷'),
    ],
    'Grupo E': [
      TimeModel(pais: 'Alemanha', bandeira: '🇩🇪'),
      TimeModel(pais: 'Curaçao', bandeira: '🇨🇼'),
      TimeModel(pais: 'Costa do Marfim', bandeira: '🇨🇮'),
      TimeModel(pais: 'Equador', bandeira: '🇪🇨'),
    ],
    'Grupo F': [
      TimeModel(pais: 'Holanda', bandeira: '🇳🇱'),
      TimeModel(pais: 'Japão', bandeira: '🇯🇵'),
      TimeModel(pais: 'Ucrânia', bandeira: '🇺🇦'),
      TimeModel(pais: 'Tunísia', bandeira: '🇹🇳'),
    ],
    'Grupo G': [
      TimeModel(pais: 'Bélgica', bandeira: '🇧🇪'),
      TimeModel(pais: 'Egito', bandeira: '🇪🇬'),
      TimeModel(pais: 'Irã', bandeira: '🇮🇷'),
      TimeModel(pais: 'Nova Zelândia', bandeira: '🇳🇿'),
    ],
    'Grupo H': [
      TimeModel(pais: 'Espanha', bandeira: '🇪🇸'),
      TimeModel(pais: 'Cabo Verde', bandeira: '🇨🇻'),
      TimeModel(pais: 'Arábia Saudita', bandeira: '🇸🇦'),
      TimeModel(pais: 'Uruguai', bandeira: '🇺🇾'),
    ],
    'Grupo I': [
      TimeModel(pais: 'França', bandeira: '🇫🇷'),
      TimeModel(pais: 'Senegal', bandeira: '🇸🇳'),
      TimeModel(pais: 'Iraque', bandeira: '🇮🇶'),
      TimeModel(pais: 'Noruega', bandeira: '🇳🇴'),
    ],
    'Grupo J': [
      TimeModel(pais: 'Argentina', bandeira: '🇦🇷'),
      TimeModel(pais: 'Argélia', bandeira: '🇩🇿'),
      TimeModel(pais: 'Áustria', bandeira: '🇦🇹'),
      TimeModel(pais: 'Jordânia', bandeira: '🇯🇴'),
    ],
    'Grupo K': [
      TimeModel(pais: 'Portugal', bandeira: '🇵🇹'),
      TimeModel(pais: 'RD Congo', bandeira: '🇨🇩'),
      TimeModel(pais: 'Uzbequistão', bandeira: '🇺🇿'),
      TimeModel(pais: 'Colômbia', bandeira: '🇨🇴'),
    ],
    'Grupo L': [
      TimeModel(pais: 'Inglaterra', bandeira: '🏴'), // ALTERADO
      TimeModel(pais: 'Croácia', bandeira: '🇭🇷'),
      TimeModel(pais: 'Gana', bandeira: '🇬🇭'),
      TimeModel(pais: 'Panamá', bandeira: '🇵🇦'),
    ],
  };

  static List<TimeModel> get todosTimes {
    List<TimeModel> times = [];
    for (var grupo in grupos.values) {
      times.addAll(grupo);
    }
    return times;
  }

  static List<TimeModel> getGrupo(String nomeGrupo) {
    return grupos[nomeGrupo] ?? [];
  }

  static bool grupoExiste(String nomeGrupo) {
    return grupos.containsKey(nomeGrupo);
  }

  static List<String> get nomesGrupos {
    return grupos.keys.toList();
  }
}
