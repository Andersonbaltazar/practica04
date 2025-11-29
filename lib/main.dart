import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/auth/login_page.dart';
import 'screens/home/home_page.dart';
import 'providers/auth_provider.dart';
import 'providers/usuario_provider.dart';
import 'providers/producto_provider.dart';
import 'providers/venta_provider.dart';
import 'models/usuario.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => UsuarioProvider()),
        ChangeNotifierProvider(create: (_) => ProductoProvider()),
        ChangeNotifierProvider(create: (_) => VentaProvider()),
      ],
      child: MaterialApp(
        title: 'Sistema de Inventario',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
          useMaterial3: true,
        ),
        home: const LoginPage(),
        routes: {
          '/login': (context) => const LoginPage(),
          '/home': (context) {
            final usuario = ModalRoute.of(context)?.settings.arguments as Usuario?;
            return HomePage(usuario: usuario ?? Usuario(
              id: 1,
              nombre: 'Usuario',
              email: 'usuario@inventario.com',
              password: 'pass123',
              rol: 'vendedor',
            ));
          },
        },
      ),
    );
  }
}
