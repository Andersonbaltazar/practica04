import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../providers/venta_provider.dart';

class ReportesPage extends StatefulWidget {
  const ReportesPage({super.key});

  @override
  State<ReportesPage> createState() => _ReportesPageState();
}

class _ReportesPageState extends State<ReportesPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<VentaProvider>(context, listen: false).loadVentas();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              'Reportes de Ventas',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Consumer<VentaProvider>(
              builder: (context, ventaProvider, _) {
                return FutureBuilder<double>(
                  future: ventaProvider.getTotalVentas(),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return const ReportCard(
                        title: 'Total de Ventas',
                        value: 'Cargando...',
                        color: Colors.green,
                      );
                    }
                    return ReportCard(
                      title: 'Total de Ventas',
                      value: '\$${snapshot.data!.toStringAsFixed(2)}',
                      color: Colors.green,
                    );
                  },
                );
              },
            ),
            const SizedBox(height: 15),
            Consumer<VentaProvider>(
              builder: (context, ventaProvider, _) {
                return FutureBuilder<int>(
                  future: ventaProvider.getCountVentas(),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return const ReportCard(
                        title: 'Cantidad de Ventas',
                        value: 'Cargando...',
                        color: Colors.blue,
                      );
                    }
                    return ReportCard(
                      title: 'Cantidad de Ventas',
                      value: '${snapshot.data}',
                      color: Colors.blue,
                    );
                  },
                );
              },
            ),
            const SizedBox(height: 20),
            const Text(
              'Productos Más Vendidos',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Consumer<VentaProvider>(
              builder: (context, ventaProvider, _) {
                return FutureBuilder<List<Map<String, dynamic>>>(
                  future: ventaProvider.getVentasPorProducto(),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return const SizedBox(
                        height: 200,
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }

                    final productos = snapshot.data ?? [];
                    if (productos.isEmpty) {
                      return const Padding(
                        padding: EdgeInsets.all(16),
                        child: Text('No hay datos de ventas aún'),
                      );
                    }

                    return ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: productos.length,
                      itemBuilder: (context, index) {
                        final producto = productos[index];
                        return Card(
                          child: ListTile(
                            title: Text(producto['nombre'] ?? 'Producto'),
                            subtitle: Text(
                              'Vendidos: ${producto['totalVendido']} unidades',
                            ),
                            trailing: Text(
                              '\$${(producto['ingresos'] as num).toStringAsFixed(2)}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.green,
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
            const SizedBox(height: 20),
            const Text(
              'Ventas por Mes (últimos 12 meses)',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Consumer<VentaProvider>(
              builder: (context, ventaProvider, _) {
                return FutureBuilder<List<Map<String, dynamic>>>(
                  future: ventaProvider.getVentasPorMes(),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return const SizedBox(
                        height: 200,
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }

                    final meses = snapshot.data ?? [];
                    if (meses.isEmpty) {
                      return const Padding(
                        padding: EdgeInsets.all(16),
                        child: Text('No hay datos de ventas aún'),
                      );
                    }

                    return ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: meses.length,
                      itemBuilder: (context, index) {
                        final mes = meses[index];
                        return Card(
                          child: ListTile(
                            title: Text(mes['mes'] ?? 'Mes'),
                            subtitle: Text(
                              'Ventas: ${mes['totalVentas']} transacciones',
                            ),
                            trailing: Text(
                              '\$${(mes['montoTotal'] as num).toStringAsFixed(2)}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.blue,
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
          ],
        ),
      ),
    );
  }
}

class ReportCard extends StatelessWidget {
  final String title;
  final String value;
  final Color color;

  const ReportCard({
    super.key,
    required this.title,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        border: Border.all(color: color),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
