import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/venta_provider.dart';
import '../../providers/producto_provider.dart';
import '../../models/producto.dart';

class CarritoPage extends StatefulWidget {
  const CarritoPage({super.key});

  @override
  State<CarritoPage> createState() => _CarritoPageState();
}

class _CarritoPageState extends State<CarritoPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ProductoProvider>(context, listen: false).loadProductos();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Consumer<VentaProvider>(
              builder: (context, ventaProvider, _) {
                final items = ventaProvider.carritoActual;

                if (items.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.shopping_cart_outlined,
                          size: 64,
                          color: Colors.grey.shade400,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Carrito vacío',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final item = items[index];
                    return Consumer<ProductoProvider>(
                      builder: (context, productoProvider, _) {
                        final producto = productoProvider.productos
                            .firstWhere((p) => p.id == item.productoId);
                        
                        return Card(
                          margin: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          child: ListTile(
                            title: Text(producto.nombre),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Precio unitario: \$${item.precioUnitario.toStringAsFixed(2)}',
                                ),
                                Text(
                                  'Subtotal: \$${item.subtotal.toStringAsFixed(2)}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.green,
                                  ),
                                ),
                              ],
                            ),
                            trailing: SizedBox(
                              width: 120,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.remove),
                                    onPressed: () {
                                      if (item.cantidad > 1) {
                                        ventaProvider.actualizarCantidadCarrito(
                                          index,
                                          item.cantidad - 1,
                                        );
                                      }
                                    },
                                  ),
                                  Text('${item.cantidad}'),
                                  IconButton(
                                    icon: const Icon(Icons.add),
                                    onPressed: () {
                                      if (item.cantidad < producto.cantidad) {
                                        ventaProvider.actualizarCantidadCarrito(
                                          index,
                                          item.cantidad + 1,
                                        );
                                      }
                                    },
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.delete,
                                        color: Colors.red),
                                    onPressed: () {
                                      ventaProvider.removeItemCarrito(index);
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(color: Colors.grey.shade300),
              ),
            ),
            child: Consumer<VentaProvider>(
              builder: (context, ventaProvider, _) {
                return Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Total:',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '\$${ventaProvider.totalCarrito.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: ventaProvider.carritoActual.isEmpty
                            ? null
                            : () => _procesarVenta(context, ventaProvider),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          backgroundColor: Colors.green,
                        ),
                        child: const Text(
                          'Procesar Venta',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: ventaProvider.carritoActual.isEmpty
                            ? null
                            : () {
                                showDialog(
                                  context: context,
                                  builder: (context) => AlertDialog(
                                    title: const Text('Limpiar Carrito'),
                                    content: const Text(
                                        '¿Deseas vaciar el carrito?'),
                                    actions: [
                                      TextButton(
                                        onPressed: () => Navigator.pop(context),
                                        child: const Text('Cancelar'),
                                      ),
                                      ElevatedButton(
                                        onPressed: () {
                                          ventaProvider.limpiarCarrito();
                                          Navigator.pop(context);
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.red,
                                        ),
                                        child: const Text('Limpiar'),
                                      ),
                                    ],
                                  ),
                                );
                              },
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          backgroundColor: Colors.red.shade300,
                        ),
                        child: const Text(
                          'Limpiar Carrito',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _mostrarProductosDisponibles(context),
        child: const Icon(Icons.add_shopping_cart),
      ),
    );
  }

  void _mostrarProductosDisponibles(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => ProductosDialog(),
    );
  }

  Future<void> _procesarVenta(
    BuildContext context,
    VentaProvider ventaProvider,
  ) async {
    final usuarioId = 1; // Obtener del usuario actual
    final success = await ventaProvider.procesarVenta(usuarioId);

    if (mounted) {
      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Venta procesada exitosamente')),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Error al procesar la venta')),
        );
      }
    }
  }
}

class ProductosDialog extends StatefulWidget {
  const ProductosDialog({super.key});

  @override
  State<ProductosDialog> createState() => _ProductosDialogState();
}

class _ProductosDialogState extends State<ProductosDialog> {
  final _cantidadController = TextEditingController();

  @override
  void dispose() {
    _cantidadController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Column(
        children: [
          AppBar(
            title: const Text('Agregar Producto al Carrito'),
            automaticallyImplyLeading: false,
            actions: [
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          Expanded(
            child: Consumer<ProductoProvider>(
              builder: (context, productoProvider, _) {
                if (productoProvider.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                final productos = productoProvider.productos
                    .where((p) => p.cantidad > 0)
                    .toList();

                if (productos.isEmpty) {
                  return const Center(
                    child: Text('No hay productos disponibles'),
                  );
                }

                return ListView.builder(
                  itemCount: productos.length,
                  itemBuilder: (context, index) {
                    final producto = productos[index];
                    return ListTile(
                      title: Text(producto.nombre),
                      subtitle: Text(
                        '\$${producto.precio.toStringAsFixed(2)} - Stock: ${producto.cantidad}',
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.add_circle),
                        onPressed: () {
                          _cantidadController.clear();
                          showDialog(
                            context: context,
                            builder: (context) => _AgregarCantidadDialog(
                              producto: producto,
                              onAdd: (cantidad) {
                                Provider.of<VentaProvider>(context, listen: false)
                                    .addItemCarrito(producto, cantidad);
                                Navigator.pop(context);
                                Navigator.pop(context);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Producto agregado al carrito'),
                                  ),
                                );
                              },
                            ),
                          );
                        },
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _AgregarCantidadDialog extends StatefulWidget {
  final Producto producto;
  final Function(int) onAdd;

  const _AgregarCantidadDialog({
    required this.producto,
    required this.onAdd,
  });

  @override
  State<_AgregarCantidadDialog> createState() => _AgregarCantidadDialogState();
}

class _AgregarCantidadDialogState extends State<_AgregarCantidadDialog> {
  late TextEditingController _cantidadController;

  @override
  void initState() {
    super.initState();
    _cantidadController = TextEditingController(text: '1');
  }

  @override
  void dispose() {
    _cantidadController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('¿Cuántas unidades deseas agregar?'),
      content: TextField(
        controller: _cantidadController,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: 'Cantidad',
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        ElevatedButton(
          onPressed: () {
            final cantidad = int.tryParse(_cantidadController.text) ?? 1;
            if (cantidad > 0 && cantidad <= widget.producto.cantidad) {
              widget.onAdd(cantidad);
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Cantidad inválida. Máximo disponible: ${widget.producto.cantidad}',
                  ),
                ),
              );
            }
          },
          child: const Text('Agregar'),
        ),
      ],
    );
  }
}
