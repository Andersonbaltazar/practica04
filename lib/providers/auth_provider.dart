import 'package:flutter/material.dart';
import '../models/usuario.dart';

class AuthProvider extends ChangeNotifier {
  Usuario? _usuarioActual;
  bool _isLoggedIn = false;

  Usuario? get usuarioActual => _usuarioActual;
  bool get isLoggedIn => _isLoggedIn;

  void login(Usuario usuario) {
    _usuarioActual = usuario;
    _isLoggedIn = true;
    notifyListeners();
  }

  void logout() {
    _usuarioActual = null;
    _isLoggedIn = false;
    notifyListeners();
  }

  bool isAdmin() => _usuarioActual?.rol == 'administrador';
  bool isVendedor() => _usuarioActual?.rol == 'vendedor';
}
