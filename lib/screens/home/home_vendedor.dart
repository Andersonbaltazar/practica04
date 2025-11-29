import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../productos/lista_productos.dart';
import '../ventas/carrito_page.dart';
import '../ventas/mis_ventas_page.dart';

class HomeVendedorPage extends StatefulWidget {
  const HomeVendedorPage({super.key});

  @override
  State<HomeVendedorPage> createState() => _HomeVendedorPageState();
}

class _HomeVendedorPageState extends State<HomeVendedorPage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const ListaProductosPage(),
    const CarritoPage(),
    const MisVentasPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sistema de Inventario - Vendedor'),
        backgroundColor: Colors.green.shade900,
        actions: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Center(
              child: Consumer<AuthProvider>(
                builder: (context, authProvider, _) {
                  return Text(
                    'Usuario: ${authProvider.usuarioActual?.nombre}',
                    style: const TextStyle(color: Colors.white),
                  );
                },
              ),
            ),
          ),
          PopupMenuButton(
            itemBuilder: (context) => [
              PopupMenuItem(
                child: const Text('Cerrar Sesión'),
                onTap: () {
                  _logout(context);
                },
              ),
            ],
          ),
        ],
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.inventory),
            label: 'Catálogo',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Carrito',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history),
            label: 'Mis Ventas',
          ),
        ],
      ),
    );
  }

  void _logout(BuildContext context) {
    Provider.of<AuthProvider>(context, listen: false).logout();
    Navigator.of(context).pushReplacementNamed('/login');
  }
}
