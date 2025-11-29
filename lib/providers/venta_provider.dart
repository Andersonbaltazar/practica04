import 'package:flutter/material.dart';
import '../database/venta_repository.dart';
import '../database/producto_repository.dart';
import '../models/venta.dart';
import '../models/producto.dart';

class VentaProvider extends ChangeNotifier {
  final VentaRepository _ventaRepository = VentaRepository();
  final ProductoRepository _productoRepository = ProductoRepository();
  
  List<Venta> _ventas = [];
  List<ItemVenta> _carritoActual = [];
  bool _isLoading = false;

  List<Venta> get ventas => _ventas;
  List<ItemVenta> get carritoActual => _carritoActual;
  bool get isLoading => _isLoading;

  double get totalCarrito => _carritoActual.fold(0, (sum, item) => sum + item.subtotal);

  Future<void> loadVentas() async {
    _isLoading = true;
    notifyListeners();
    
    _ventas = await _ventaRepository.getAllVentas();
    
    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadVentasByUsuario(int usuarioId) async {
    _isLoading = true;
    notifyListeners();
    
    _ventas = await _ventaRepository.getVentasByUsuario(usuarioId);
    
    _isLoading = false;
    notifyListeners();
  }

  void addItemCarrito(Producto producto, int cantidad) {
    final existe = _carritoActual.indexWhere((item) => item.productoId == producto.id);
    
    if (existe != -1) {
      final item = _carritoActual[existe];
      _carritoActual[existe] = ItemVenta(
        ventaId: item.ventaId,
        productoId: item.productoId,
        cantidad: item.cantidad + cantidad,
        precioUnitario: item.precioUnitario,
      );
    } else {
      _carritoActual.add(ItemVenta(
        ventaId: 0,
        productoId: producto.id!,
        cantidad: cantidad,
        precioUnitario: producto.precio,
      ));
    }
    notifyListeners();
  }

  void removeItemCarrito(int index) {
    if (index < _carritoActual.length) {
      _carritoActual.removeAt(index);
      notifyListeners();
    }
  }

  void actualizarCantidadCarrito(int index, int nuevaCantidad) {
    if (index < _carritoActual.length && nuevaCantidad > 0) {
      final item = _carritoActual[index];
      _carritoActual[index] = ItemVenta(
        ventaId: item.ventaId,
        productoId: item.productoId,
        cantidad: nuevaCantidad,
        precioUnitario: item.precioUnitario,
      );
      notifyListeners();
    }
  }

  void limpiarCarrito() {
    _carritoActual.clear();
    notifyListeners();
  }

  Future<bool> procesarVenta(int usuarioId) async {
    try {
      if (_carritoActual.isEmpty) {
        return false;
      }

      double total = totalCarrito;
      
      // Crear venta
      final venta = Venta(
        usuarioId: usuarioId,
        fecha: DateTime.now(),
        total: total,
        items: _carritoActual,
      );
      
      final ventaId = await _ventaRepository.insertVenta(venta);
      
      // Insertar items de venta y actualizar stock
      for (var item in _carritoActual) {
        await _ventaRepository.insertItemVenta(ItemVenta(
          ventaId: ventaId,
          productoId: item.productoId,
          cantidad: item.cantidad,
          precioUnitario: item.precioUnitario,
        ));
        
        // Actualizar stock del producto
        final producto = await _productoRepository.getProductoById(item.productoId);
        if (producto != null) {
          final productoActualizado = producto.copyWith(
            cantidad: producto.cantidad - item.cantidad,
          );
          await _productoRepository.updateProducto(productoActualizado);
        }
      }
      
      limpiarCarrito();
      await loadVentas();
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> deleteVenta(int id) async {
    try {
      await _ventaRepository.deleteVenta(id);
      await loadVentas();
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<double> getTotalVentas() async {
    return await _ventaRepository.getTotalVentas();
  }

  Future<int> getCountVentas() async {
    return await _ventaRepository.getCountVentas();
  }

  Future<List<Map<String, dynamic>>> getVentasPorProducto() async {
    return await _ventaRepository.getVentasPorProducto();
  }

  Future<List<Map<String, dynamic>>> getVentasPorMes() async {
    return await _ventaRepository.getVentasPorMes();
  }
}
