import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'dart:io';

part 'app_database.g.dart';

class Clientes extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nome => text()();
  TextColumn get cpf => text()();
  TextColumn get telefone => text()();
}

@DriftDatabase(tables: [Clientes])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_abrirConexao());

  @override
  int get schemaVersion => 1;

  Future<int> inserirCliente(ClientesCompanion cliente) =>
      into(clientes).insert(cliente);

  Future<List<Cliente>> listarClientes() =>
      select(clientes).get();

  // Atualizar cliente existente
  Future<bool> atualizarCliente(Cliente cliente) =>
    update(clientes).replace(cliente);
  // Excluir cliente por ID
  Future<int> excluirCliente(int id) =>
    (delete(clientes)..where((t) => t.id.equals(id))).go();

}

LazyDatabase _abrirConexao() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory(); // pasta local do app
    final path = p.join(dir.path, 'clientes.db'); // nome do arquivo do banco
    return NativeDatabase(File(path)); // retorna o banco SQLite nativo
  });
}
