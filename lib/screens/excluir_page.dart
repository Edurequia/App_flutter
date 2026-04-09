import 'package:flutter/material.dart';
import '../database/app_database.dart';

class ExcluirPage extends StatefulWidget {
  @override
  _ExcluirPageState createState() => _ExcluirPageState();
}

class _ExcluirPageState extends State<ExcluirPage> {
  final db = AppDatabase();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Excluir Clientes'), 
      ),
      
      body: FutureBuilder<List<Cliente>>(
        future: db.listarClientes(), 
        
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator()); 
          }

          final clientes = snapshot.data!;

          if (clientes.isEmpty) {
            return Center(child: Text('Não há clientes para excluir.'));
          }

          return ListView.builder(
            itemCount: clientes.length, // Quantidade total de clientes no banco
            itemBuilder: (context, index) {
              final cliente = clientes[index]; // Pega os dados do cliente atual (da linha X)

              return ListTile(
                title: Text(cliente.nome), 
                subtitle: Text('CPF: ${cliente.cpf}'), 
                
                trailing: IconButton(
                  icon: Icon(Icons.delete, color: Colors.red), // Ícone de lixeira vermelho
                  onPressed: () async {
                    await db.excluirCliente(cliente.id);
                    
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Cliente ${cliente.nome} removido com sucesso!'),
                        backgroundColor: Colors.redAccent, // Fundo vermelho para combinar com a ação
                      ),
                    );

                    setState(() {}); 
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}