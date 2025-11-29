import 'package:flutter/material.dart';
import '../database/usuario_repository.dart';
import '../models/usuario.dart';

class UsuarioProvider extends ChangeNotifier {
  final UsuarioRepository _usuarioRepository = UsuarioRepository();
  List<Usuario> _usuarios = [];
  bool _isLoading = false;

  List<Usuario> get usuarios => _usuarios;
  bool get isLoading => _isLoading;

  Future<void> loadUsuarios() async {
    _isLoading = true;
    notifyListeners();
    
    _usuarios = await _usuarioRepository.getAllUsuarios();
    
    _isLoading = false;
    notifyListeners();
  }

  Future<bool> addUsuario(Usuario usuario) async {
    try {
      await _usuarioRepository.insertUsuario(usuario);
      await loadUsuarios();
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> updateUsuario(Usuario usuario) async {
    try {
      await _usuarioRepository.updateUsuario(usuario);
      await loadUsuarios();
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> deleteUsuario(int id) async {
    try {
      await _usuarioRepository.deleteUsuario(id);
      await loadUsuarios();
      return true;
    } catch (e) {
      return false;
    }
  }
}
