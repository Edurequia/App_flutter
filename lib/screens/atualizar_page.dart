import 'package:flutter/material.dart';
import '../database/app_database.dart';

class AtualizarPage extends StatefulWidget {
  @override
  _AtualizarPageState createState() => _AtualizarPageState();
}

class _AtualizarPageState extends State<AtualizarPage> {
  final db = AppDatabase();
  
  final _nomeController = TextEditingController();
  
  Cliente? _clienteSelecionado;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Atualizar Cliente')),
      body: Column(
        children: [
          Expanded(
            child: FutureBuilder<List<Cliente>>(
              future: db.listarClientes(), 
              builder: (context, snapshot) {
                if (!snapshot.hasData) return Center(child: CircularProgressIndicator());
                
                final listaDeClientes = snapshot.data!;

                return ListView.builder(
                  itemCount: listaDeClientes.length,
                  itemBuilder: (context, index) {
                    final c = listaDeClientes[index];
                    return ListTile(
                      title: Text(c.nome), // Mostra o nome na lista
                      subtitle: Text('CPF: ${c.cpf}'), // Mostra o CPF abaixo do nome
                      trailing: Icon(Icons.edit, color: Colors.blue), // Ícone de lápis à direita
                      onTap: () {
                        setState(() {
                          _clienteSelecionado = c; // Guarda o cliente clicado na variável
                          _nomeController.text = c.nome; // Carrega o nome dele no campo de texto (TextField)
                        });
                      },
                    );
                  },
                );
              },
            ),
          ),
          
          if (_clienteSelecionado != null)
            Container(
              padding: EdgeInsets.all(20),
              // Decoração visual: fundo azul claro e borda no topo para separar da lista
              decoration: BoxDecoration(
                color: Colors.blue[50], 
                border: Border(top: BorderSide(color: Colors.blue, width: 2)),
              ),
              child: Column(
                children: [
                  Text('Editando Dados de: ${_clienteSelecionado!.nome}', 
                       style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue[900])),
                  
                  const SizedBox(height: 10), // Espaçador entre os elementos

                  TextField(
                    controller: _nomeController, // O texto digitado pelo usuário fica guardado aqui
                    decoration: InputDecoration(
                      labelText: 'Novo Nome',
                      border: OutlineInputBorder(), // Borda ao redor do campo de texto
                      fillColor: Colors.white,
                      filled: true,
                    ),
                  ),
                  
                  const SizedBox(height: 15),
                  
                  ElevatedButton.icon(
                    icon: Icon(Icons.check),
                    label: Text('CONFIRMAR ALTERAÇÃO'),
                    style: ElevatedButton.styleFrom(minimumSize: Size(double.infinity, 50)),
                    onPressed: () async {
                      final clienteAtualizado = Cliente(
                        id: _clienteSelecionado!.id, 
                        nome: _nomeController.text,  // Pega o novo valor digitado
                        cpf: _clienteSelecionado!.cpf, // Mantém o CPF antigo
                        telefone: _clienteSelecionado!.telefone, // Mantém o telefone antigo
                      );

                      await db.atualizarCliente(clienteAtualizado);

                      setState(() {
                        _clienteSelecionado = null; 
                        _nomeController.clear();
                      });

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Cliente atualizado com sucesso!'),
                          backgroundColor: Colors.green,
                        ),
                      );
                    },
                  )
                ],
              ),
            ),
        ],
      ),
    );
  }
}