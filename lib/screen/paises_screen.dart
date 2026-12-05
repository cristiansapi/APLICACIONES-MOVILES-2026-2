
import 'package:flutter/material.dart';

import '../models/pais.dart';
import '../services/pais_service.dart';

class PaisesScreen extends StatefulWidget {
  const PaisesScreen({super.key});

  @override
  State<PaisesScreen> createState() => _PaisesScreenState();
}

class _PaisesScreenState extends State<PaisesScreen> {
  final PaisService _paisService = PaisService();

  late Future<List<Pais>> _paisesFuture;

  @override
  void initState() {
    super.initState();
    _cargarPaises();
  }

  void _cargarPaises() {
    _paisesFuture = _paisService.listarPaises();
  }

  Future<void> _actualizarPaises() async {
    setState(() {
      _cargarPaises();
    });

    await _paisesFuture;
  }

  Widget _mostrarBandera(Pais pais) {
    if (pais.banderaUrl.isEmpty) {
      return Text(
        pais.banderaEmoji,
        style: const TextStyle(fontSize: 38),
      );
    }

    return Image.network(
      pais.banderaUrl,
      width: 65,
      height: 45,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return Text(
          pais.banderaEmoji,
          style: const TextStyle(fontSize: 38),
        );
      },
    );
  }

  Widget _crearLista(List<Pais> paises) {
    if (paises.isEmpty) {
      return const Center(
        child: Text('No se encontraron países'),
      );
    }

    return RefreshIndicator(
      onRefresh: _actualizarPaises,
      child: ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(12),
        itemCount: paises.length,
        itemBuilder: (context, index) {
          final pais = paises[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              contentPadding: const EdgeInsets.all(12),

              leading: SizedBox(
                width: 65,
                height: 50,
                child: Center(
                  child: _mostrarBandera(pais),
                ),
              ),

              title: Text(
                pais.nombre,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),

              subtitle: Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Capital: ${pais.capital}'),
                    Text('Región: ${pais.region}'),
                    Text('Código: ${pais.codigo}'),
                    Text(
                      'Población: ${pais.poblacion}',
                    ),
                  ],
                ),
              ),

              isThreeLine: true,
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Países del mundo'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: _actualizarPaises,
            icon: const Icon(Icons.refresh),
            tooltip: 'Actualizar',
          ),
        ],
      ),

      body: FutureBuilder<List<Pais>>(
        future: _paisesFuture,

        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      size: 50,
                      color: Colors.red,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'No se pudieron cargar los países',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: _actualizarPaises,
                      child: const Text('Reintentar'),
                    ),
                  ],
                ),
              ),
            );
          }

          final paises = snapshot.data ?? [];

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: Text(
                  'Países encontrados: ${paises.length}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),

              Expanded(
                child: _crearLista(paises),
              ),
            ],
          );
        },
      ),
    );
  }
}
