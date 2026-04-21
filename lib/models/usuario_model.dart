class UsuarioModel {
  int? id;
  String nome;
  String email;
  String senha;
  String dataCriacao;
  bool estaLogado;

  UsuarioModel({
    this.id,
    required this.nome,
    required this.email,
    required this.senha,
    required this.dataCriacao,
    this.estaLogado = false,
  });

  // Converter para Map (para salvar no banco)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nome': nome,
      'email': email,
      'senha': senha,
      'data_criacao': dataCriacao,
      'esta_logado': estaLogado ? 1 : 0, // SQLite não tem bool, usa 0/1
    };
  }

  // Criar objeto a partir do Map (para ler do banco)
  factory UsuarioModel.fromMap(Map<String, dynamic> map) {
    return UsuarioModel(
      id: map['id'],
      nome: map['nome'],
      email: map['email'],
      senha: map['senha'],
      dataCriacao: map['data_criacao'],
      estaLogado: map['esta_logado'] == 1,
    );
  }

  // Cópia do usuário
  UsuarioModel copy() {
    return UsuarioModel(
      id: id,
      nome: nome,
      email: email,
      senha: senha,
      dataCriacao: dataCriacao,
      estaLogado: estaLogado,
    );
  }

  @override
  String toString() {
    return 'UsuarioModel(id: $id, nome: $nome, email: $email, estaLogado: $estaLogado)';
  }
}
