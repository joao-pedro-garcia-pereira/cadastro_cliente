import 'package:flutter/material.dart';
import 'package:gerenciador_cliente/modelos/cliente.dart'; //importa nosso modelo de BD

//instancianciando nosso BD 
final GerenciadorClientes gerenciadorClientes = GerenciadorClientes();

void main(){
  gerenciadorClientes.cadastrados(
    Cliente(nome: 'Admin', email: 'admin@email', senha: 'admin')
  );
runApp(const AplicativosClientes());
}

class AplicativosClientes extends StatelessWidget{
  const AplicativosClientes({super.key});

  @override
    Widget build(BuildContext cotext){
      return MaterialApp(
      title: 'Sistema de Cliente',
      debugShowCheckedModeBanner: false,
        theme: ThemeData(
        primarySwatch: Colors.indigo,
        useMaterial3: true,
        ),
         home: TelaPrincipal(
          cliente: Cliente(nome: 'DEV', email: 'dev@email.com', senha: '0' )
        ),
      );
    }
}

class TelaPrincipal extends StatelessWidget {
  final Cliente cliente;

  const TelaPrincipal({super.key, required this.cliente});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: const Text('Tela Principal (em construção)')),
      body: Center(
        child: Text(
          'Bem Vindo, ${cliente.nome}',
           style: const TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}


class TelaLogin extends StatelessWidget{
  const TelaLogin({super.key});
    @override
    Widget build(BuildContext context) => const Scaffold(body: Center(
      child: Text('Login...'),
      )
    );
}

class TelaCadastro  extends StatelessWidget {
  const TelaCadastro({super.key});
  @override
  Widget build(BuildContext contex) => const Scaffold(
    body: Center(child: Text('Cadastro...'),),
  );
}