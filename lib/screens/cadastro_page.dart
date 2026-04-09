import 'package:flutter/material.dart';

import '../database/app_database.dart';

import 'package:drift/drift.dart' as drift;

class CadastroPage extends StatefulWidget {
  @override
  _CadastroPageState createState() => _CadastroPageState();
}

class _CadastroPageState extends State<CadastroPage> {
  final _formKey = GlobalKey<FormState>();

  final _nomeController = TextEditingController();     // Controla o campo Nome
  final _cpfController = TextEditingController();      // Controla o campo CPF
  final _telefoneController = TextEditingController(); // Controla o campo Telefone

  final db = AppDatabase();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,

      appBar: AppBar(
        title: Text('Gerenciamento de Clientes'), // Título atualizado para o sistema completo
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),

        child: Form(
          key: _formKey, // Liga a chave do formulário para validação

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch, // Altera o alinhamento para esticar os botões na largura total

            children: [
              const Text('Novo Cadastro', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), // Título da seção
              const SizedBox(height: 10), // Espaçamento

              TextFormField(
                controller: _nomeController, // Liga ao controlador do nome
                decoration: InputDecoration(labelText: 'Nome', border: OutlineInputBorder()), // Define rótulo e borda
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Informe o nome'; // Mensagem de erro
                  }
                  return null; // Tudo certo
                },
              ),
              const SizedBox(height: 10), // Espaço entre campos

              TextFormField(
                controller: _cpfController, // Liga ao controlador do CPF
                decoration: InputDecoration(labelText: 'CPF', border: OutlineInputBorder()), // Rótulo do campo e borda
                keyboardType: TextInputType.number, // Define o teclado como numérico para facilitar o preenchimento
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Informe o CPF';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 10), // Espaço entre campos

              TextFormField(
                controller: _telefoneController, // Liga ao controlador do telefone
                decoration: InputDecoration(labelText: 'Telefone', border: OutlineInputBorder()), // Rótulo e borda
                keyboardType: TextInputType.phone, // Define o teclado para padrão de telefone
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Informe o telefone';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20), 

              ElevatedButton.icon(
                icon: const Icon(Icons.save), // Adicionado ícone de salvar
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15), // Preenchimento vertical
                ),
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    final cliente = ClientesCompanion(
                      nome: drift.Value(_nomeController.text),         // Nome digitado
                      cpf: drift.Value(_cpfController.text),           // CPF digitado
                      telefone: drift.Value(_telefoneController.text), // Telefone digitado
                    );

                    await db.inserirCliente(cliente); // Insere no banco

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Cliente salvo com sucesso!')),
                    );

                    _nomeController.clear(); // Limpa campo
                    _cpfController.clear();  // Limpa campo
                    _telefoneController.clear(); // Limpa campo
                  }
                },
                label: Text('SALVAR CLIENTE'), // Texto do botão
              ),

              const SizedBox(height: 20), // Espaçamento para o menu de gerenciamento
              const Divider(), // Linha horizontal para separar as seções
              const SizedBox(height: 10), // Espaçamento
              const Text('Menu de Gerenciamento', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), // Título do menu
              const SizedBox(height: 15), // Espaçamento

              // Botão para navegar até a tela de listagem de clientes
              OutlinedButton.icon(
                icon: const Icon(Icons.list), // Ícone de lista
                style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 15)), // Estilo do botão
                onPressed: () {
                  Navigator.pushNamed(context, '/listar'); // Navega para rota /listar
                },
                label: Text('VER LISTA DE CLIENTES'), // Texto do botão
              ),

              const SizedBox(height: 10), // Espaço entre botões

              OutlinedButton.icon(
                icon: const Icon(Icons.edit, color: Colors.orange), // Ícone de editar em laranja
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15), // Espaçamento interno
                  foregroundColor: Colors.orange, // Cor do texto e ícone
                  side: const BorderSide(color: Colors.orange), // Cor da borda
                ),
                onPressed: () {
                  Navigator.pushNamed(context, '/atualizar'); // Navega para rota /atualizar definida no main.dart
                },
                label: const Text('EDITAR / ATUALIZAR CLIENTE'), // Texto do botão
              ),

              const SizedBox(height: 10), // Espaço entre botões

              OutlinedButton.icon(
                icon: const Icon(Icons.delete_forever, color: Colors.red), // Ícone de lixeira em vermelho
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15), // Espaçamento interno
                  foregroundColor: Colors.red, // Cor do texto e ícone
                  side: const BorderSide(color: Colors.red), // Cor da borda
                ),
                onPressed: () {
                  Navigator.pushNamed(context, '/excluir'); // Navega para rota /excluir definida no main.dart
                },
                label: const Text('EXCLUIR CLIENTE'), // Texto do botão
              ),
            ],
          ),
          
        ),
      ),
      bottomNavigationBar: Padding(
       padding: const EdgeInsets.all(10),
       child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: const <Widget>[
          Icon(Icons.favorite, color: Colors.pink),
          Icon(Icons.audiotrack, color: Colors.green),
          Icon(Icons.beach_access, color: Colors.blue),
        ],
      ),
    ),
    );
  }
}