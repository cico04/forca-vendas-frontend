import 'package:flutter/material.dart';
import '../widgets/sales_chart.dart';
import '../widgets/summary_cards.dart';
import '../widgets/recent_activity.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      body: Column(
        children: [
          // HEADER COM GRADIENTE
          Container(
            padding: const EdgeInsets.only(
                top: 50, left: 20, right: 20, bottom: 30),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF1565C0),
                  Color(0xFF1E88E5),
                  Color(0xFF42A5F5),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 28,
                  backgroundImage: NetworkImage(
                    "https://i.pravatar.cc/150?img=3",
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Olá,",
                          style: TextStyle(
                              color: Colors.white70,
                              fontSize: 14)),
                      Text("João Silva",
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
                const Icon(Icons.notifications,
                    color: Colors.white, size: 28)
              ],
            ),
          ),

          const SizedBox(height: 16),

          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: const [
                  SalesChart(),
                  SizedBox(height: 16),
                  SummaryCards(),
                  SizedBox(height: 16),
                  RecentActivity(),
                  SizedBox(height: 20),
                ],
              ),
            ),
          )
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: const Color(0xFF1E88E5),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home), label: "Início"),
          BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart), label: "Pedidos"),
          BottomNavigationBarItem(
              icon: Icon(Icons.inventory), label: "Produtos"),
          BottomNavigationBarItem(
              icon: Icon(Icons.people), label: "Clientes"),
          BottomNavigationBarItem(
              icon: Icon(Icons.settings), label: "Config"),
        ],
      ),
    );
  }
}
