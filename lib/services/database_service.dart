import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/usuario_model.dart';

class DatabaseService {
  // Instância única do banco (Singleton)
  static final DatabaseService _instance = DatabaseService._internal();
  factory DatabaseService() => _instance;
  DatabaseService._internal();

  static Database? _database;

  // Getter para acessar o banco de dados
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  // Inicializar o banco de dados
  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'copa2026.db');

    return await openDatabase(path, version: 1, onCreate: _onCreate);
  }

  // Criar tabelas quando o banco for criado pela primeira vez
  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE usuarios(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nome TEXT NOT NULL,
        email TEXT UNIQUE NOT NULL,
        senha TEXT NOT NULL,
        data_criacao TEXT NOT NULL,
        esta_logado INTEGER DEFAULT 0
      )
    ''');

    print('✅ Banco de dados criado com sucesso!');
  }

  // ============ MÉTODOS DE USUÁRIO ============

  // 1. Criar novo usuário (cadastro)
  Future<bool> criarUsuario(UsuarioModel usuario) async {
    try {
      final db = await database;

      // Verificar se email já existe
      final existingUser = await db.query(
        'usuarios',
        where: 'email = ?',
        whereArgs: [usuario.email],
      );

      if (existingUser.isNotEmpty) {
        return false; // Email já cadastrado
      }

      // Inserir novo usuário
      await db.insert('usuarios', usuario.toMap());
      return true; // Sucesso
    } catch (e) {
      print('Erro ao criar usuário: $e');
      return false;
    }
  }

  // 2. Fazer login
  Future<UsuarioModel?> login(String email, String senha) async {
    try {
      final db = await database;

      final List<Map<String, dynamic>> result = await db.query(
        'usuarios',
        where: 'email = ? AND senha = ?',
        whereArgs: [email, senha],
      );

      if (result.isNotEmpty) {
        // Login bem-sucedido
        final usuario = UsuarioModel.fromMap(result.first);

        // Primeiro, deslogar todos os usuários
        await db.update(
          'usuarios',
          {'esta_logado': 0},
          where: '1 = 1', // Todos os registros
        );

        // Depois, logar o usuário atual
        await db.update(
          'usuarios',
          {'esta_logado': 1},
          where: 'id = ?',
          whereArgs: [usuario.id],
        );

        return usuario;
      }
      return null; // Credenciais inválidas
    } catch (e) {
      print('Erro no login: $e');
      return null;
    }
  }

  // 3. Verificar se existe usuário logado
  Future<UsuarioModel?> getUsuarioLogado() async {
    try {
      final db = await database;

      final List<Map<String, dynamic>> result = await db.query(
        'usuarios',
        where: 'esta_logado = 1',
      );

      if (result.isNotEmpty) {
        return UsuarioModel.fromMap(result.first);
      }
      return null;
    } catch (e) {
      print('Erro ao buscar usuário logado: $e');
      return null;
    }
  }

  // 4. Fazer logout
  Future<bool> logout(int userId) async {
    try {
      final db = await database;

      await db.update(
        'usuarios',
        {'esta_logado': 0},
        where: 'id = ?',
        whereArgs: [userId],
      );
      return true;
    } catch (e) {
      print('Erro ao fazer logout: $e');
      return false;
    }
  }

  // 5. Buscar usuário por ID
  Future<UsuarioModel?> getUsuarioById(int id) async {
    try {
      final db = await database;

      final List<Map<String, dynamic>> result = await db.query(
        'usuarios',
        where: 'id = ?',
        whereArgs: [id],
      );

      if (result.isNotEmpty) {
        return UsuarioModel.fromMap(result.first);
      }
      return null;
    } catch (e) {
      print('Erro ao buscar usuário: $e');
      return null;
    }
  }

  // 6. Deletar todos os usuários (para testes)
  Future<void> deletarTodosUsuarios() async {
    try {
      final db = await database;
      await db.delete('usuarios');
      print('✅ Todos os usuários foram deletados');
    } catch (e) {
      print('Erro ao deletar usuários: $e');
    }
  }
}
