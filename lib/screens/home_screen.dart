import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:app_recompensas/services/auth_service.dart';
import 'package:app_recompensas/widgets/sales_chart.dart';
import 'package:app_recompensas/widgets/summary_cards.dart';
import 'package:app_recompensas/widgets/recent_activity.dart';
import 'package:app_recompensas/screens/clients_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthService>();

    final List<Widget> _pages = [
      // 🔵 HOME ORIGINAL
      Column(
        children: [
          Container(
            padding: const EdgeInsets.only(
              top: 50,
              left: 20,
              right: 20,
              bottom: 30,
            ),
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
                  backgroundImage: AssetImage('assets/user.png'),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Olá,",
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                      Text(
                        auth.userName,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.notifications, color: Colors.white, size: 28),
                const SizedBox(width: 12),
                GestureDetector(
                  onTap: () {
                    context.read<AuthService>().logout();
                  },
                  child: const Icon(
                    Icons.logout,
                    color: Colors.white,
                    size: 26,
                  ),
                ),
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
          ),
        ],
      ),

      // 👥 CLIENTES
      const ClientsScreen(),

      // 🛒 PEDIDOS (placeholder)
      const Center(child: Text("Pedidos")),

      // 📦 PRODUTOS (placeholder)
      const Center(child: Text("Produtos")),

      // ⚙ CONFIG (placeholder)
      const Center(child: Text("Configurações")),
    ];

    return Scaffold(
      backgroundColor: const Color.fromRGBO(244, 246, 250, 1),
      body: _pages[_selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        selectedItemColor: const Color(0xFF1E88E5),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Início"),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: "Clientes"),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: "Pedidos",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.inventory),
            label: "Produtos",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Config"),
        ],
      ),
    );
  }
}
