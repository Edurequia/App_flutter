import 'package:flutter/material.dart';

import '../database/app_database.dart';

class ListarPage extends StatelessWidget {
  final db = AppDatabase();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Lista de Clientes')),

      body: FutureBuilder<List<Cliente>>(
        future: db.listarClientes(), 

        builder: (context, snapshot) {
          
          if (snapshot.hasError) {
            return Center(child: Text('Erro ao carregar dados!'));
          }

          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator()); // Mostra o círculo girando
          }

          final clientes = snapshot.data!; 

          if (clientes.isEmpty) {
            return Center(child: Text('Nenhum cliente cadastrado.'));
          }

          return ListView.builder(
            itemCount: clientes.length, // Define quantos itens a lista terá

            itemBuilder: (context, index) {
              final cliente = clientes[index]; // Pega o cliente específico daquela posição

              return ListTile(
                leading: CircleAvatar(
                  child: Text(cliente.nome[0].toUpperCase()), // Pega a primeira letra do nome
                ),
                title: Text(cliente.nome), // Nome em destaque
                subtitle: Text(
                  'CPF: ${cliente.cpf} \nTel: ${cliente.telefone}', // \n quebra a linha
                ),
                isThreeLine: true, 
              );
            },
          );
        },
      ),
    );
  }
}