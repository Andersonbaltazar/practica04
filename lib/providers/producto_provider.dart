import 'package:flutter/material.dart';
import '../database/producto_repository.dart';
import '../models/producto.dart';

class ProductoProvider extends ChangeNotifier {
  final ProductoRepository _productoRepository = ProductoRepository();
  List<Producto> _productos = [];
  List<Producto> _productosFiltrados = [];
  bool _isLoading = false;

  List<Producto> get productos => _productos;
  List<Producto> get productosFiltrados => _productosFiltrados;
  bool get isLoading => _isLoading;

  Future<void> loadProductos() async {
    _isLoading = true;
    notifyListeners();
    
    _productos = await _productoRepository.getAllProductos();
    _productosFiltrados = _productos;
    
    _isLoading = false;
    notifyListeners();
  }

  Future<bool> addProducto(Producto producto) async {
    try {
      await _productoRepository.insertProducto(producto);
      await loadProductos();
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> updateProducto(Producto producto) async {
    try {
      await _productoRepository.updateProducto(producto);
      await loadProductos();
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> deleteProducto(int id) async {
    try {
      await _productoRepository.deleteProducto(id);
      await loadProductos();
      return true;
    } catch (e) {
      return false;
    }
  }

  void searchProductos(String searchTerm) {
    if (searchTerm.isEmpty) {
      _productosFiltrados = _productos;
    } else {
      _productosFiltrados = _productos
          .where((p) =>
              p.nombre.toLowerCase().contains(searchTerm.toLowerCase()) ||
              p.marca.toLowerCase().contains(searchTerm.toLowerCase()) ||
              p.descripcion.toLowerCase().contains(searchTerm.toLowerCase()))
          .toList();
    }
    notifyListeners();
  }

  Future<List<String>> getCategorias() async {
    return await _productoRepository.getCategorias();
  }

  Future<List<Producto>> getProductosBajoStock() async {
    return await _productoRepository.getProductosBajoStock();
  }
}
