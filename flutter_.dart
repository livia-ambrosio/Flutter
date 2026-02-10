import 'package:flutter/material.dart';

// 1. Definição do Enum
enum StatusPedido { processando, enviado, entregue }

// 2. Definição da Classe Produto
class Produto {
  int id;
  String nome;
  double preco;
  bool disponivel;

  Produto({
    required this.id,
    required this.nome,
    required this.preco,
    required this.disponivel,
  });
}

void main() => runApp(MaterialApp(home: CarrinhoPage()));

class CarrinhoPage extends StatelessWidget {
  // 3. Estrutura do Carrinho (Lista)
  final List<Produto> carrinho = [
    Produto(id: 1, nome: "Pixel 6", preco: 2500.00, disponivel: true),
    Produto(id: 2, nome: "Pixel 7", preco: 3200.00, disponivel: true),
  ];

  // 4. Lógica de Cálculo
  double calcularTotal() {
    double total = carrinho.fold(0, (total, item) => total + item.preco);
    double desconto = total * 0.10;
    return total - desconto;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Meu Carrinho")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: carrinho.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(carrinho[index].nome),
                  subtitle:
                      Text("R\$ ${carrinho[index].preco.toStringAsFixed(2)}"),
                  trailing: Icon(Icons.check_circle, color: Colors.green),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Text(
              "Total com desconto: R\$ ${calcularTotal().toStringAsFixed(2)}",
              style: TextStyle(fontSize: 24),
            ),
          )
        ],
      ),
    );
  }
}