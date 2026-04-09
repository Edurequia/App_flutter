import 'package:flutter/material.dart';

import 'screens/cadastro_page.dart';  
import 'screens/listar_page.dart';    
import 'screens/excluir_page.dart';  
import 'screens/atualizar_page.dart';

void main() {
  runApp(const MyApp()); 
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cadastro de Clientes',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue, 
        useMaterial3: false,
      ), 
      initialRoute: '/',
      
      routes: {
        '/': (context) => CadastroPage(),        // Rota para a página de cadastro (Home)
        '/listar': (context) => ListarPage(),    // Rota para visualizar a lista de clientes
        '/excluir': (context) => ExcluirPage(),   // Rota para a página de remoção de registros
        '/atualizar': (context) => AtualizarPage(), // Rota para a página de edição de registros
      },
    );
    
  }
}