import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/usuario.dart';
import '../../providers/auth_provider.dart';
import 'home_admin.dart';
import 'home_vendedor.dart';

class HomePage extends StatefulWidget {
  final Usuario usuario;

  const HomePage({super.key, required this.usuario});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    // Establecer el usuario en el AuthProvider
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      if (!authProvider.isLoggedIn) {
        authProvider.login(widget.usuario);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return widget.usuario.rol == 'administrador'
        ? const HomeAdminPage()
        : const HomeVendedorPage();
  }
}
