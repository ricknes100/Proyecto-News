import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:news_app/services/news_service.dart';
import 'package:news_app/widgets/lista_noticias.dart';

class Tab2Page extends StatefulWidget {
  const Tab2Page({super.key});

  @override
  State<Tab2Page> createState() => _Tab2PageState();
}

class _Tab2PageState extends State<Tab2Page> {
  final List<Map<String, String>> categorias = [
    {'label': 'Tecnología', 'value': 'technology'},
    {'label': 'Deportes', 'value': 'sports'},
    {'label': 'Cultura', 'value': 'entertainment'},
    {'label': 'Negocios', 'value': 'business'},
    {'label': 'Salud', 'value': 'health'},
    {'label': 'Ciencia', 'value': 'science'},
  ];

  String categoriaSeleccionada = 'technology';

  @override
  void initState() {
    super.initState();
    // Carga inicial de la primera categoría
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<NewsService>(
        context,
        listen: false,
      ).getHeadlinesByCategory(categoriaSeleccionada);
    });
  }

  @override
  Widget build(BuildContext context) {
    final newsService = Provider.of<NewsService>(context);
    final noticias = newsService.categoryHeadlines[categoriaSeleccionada] ?? [];

    return Scaffold(
      body: Column(
        children: [
          // categorias
          SizedBox(
            height: 50,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              children: categorias.map((categoria) {
                final seleccionada = categoria['value'] == categoriaSeleccionada;
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: ChoiceChip(
                    label: Text(categoria['label']!),
                    selected: seleccionada,
                    onSelected: (_) {
                      setState(() => categoriaSeleccionada = categoria['value']!);
                      newsService.getHeadlinesByCategory(categoria['value']!);
                    },
                  ),
                );
              }).toList(),
            ),
          ),
          // noticias
          Expanded(
            child: newsService.isLoadingCategory && noticias.isEmpty
                ? const Center(child: CircularProgressIndicator())
                : ListaNoticias(noticias: noticias),
          ),
        ],
      ),
    );
  }
}