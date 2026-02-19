import 'package:flutter/material.dart';

class SummaryCards extends StatelessWidget {
  const SummaryCards({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: const [
          _Item(titulo: "Faturamento", valor: "R\$ 12.450"),
          _Item(titulo: "Pedidos", valor: "86"),
          _Item(titulo: "Clientes", valor: "52"),
        ],
      ),
    );
  }
}

class _Item extends StatelessWidget {
  final String titulo;
  final String valor;

  const _Item({required this.titulo, required this.valor});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(titulo, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        Text(valor, style: const TextStyle(fontSize: 18)),
      ],
    );
  }
}
