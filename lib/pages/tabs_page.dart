import 'package:flutter/material.dart';
import 'package:news_app/pages/tab1_page.dart';
import 'package:news_app/pages/tab2_page.dart';
import 'package:provider/provider.dart';

class TabsPage extends StatelessWidget {
  const TabsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (BuildContext context) => _NavegacionModel(),
      child: Scaffold(body: 
        SafeArea(child: _Paginas()
      ), 
      bottomNavigationBar: _Navegacion()),
    );
  }
}

class _Navegacion extends StatelessWidget {
  const _Navegacion({super.key});

  @override
  Widget build(BuildContext context) {
    final navegacionModel = Provider.of<_NavegacionModel>(context);

    return BottomNavigationBar(
      currentIndex: navegacionModel.paginaActual,
      type: BottomNavigationBarType.fixed, // evita que se "encojan" con 3+ items
      onTap: (index) => navegacionModel.paginaActual = index,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.article), label: 'Top'),
        BottomNavigationBarItem(icon: Icon(Icons.category), label: 'Categorías'),
      ],
    );
  }
}

class _Paginas extends StatelessWidget {
  const _Paginas({super.key});

  @override
  Widget build(BuildContext context) {
    final navegacionModel = Provider.of<_NavegacionModel>(context);
    return PageView(
      controller: navegacionModel.pageController,
      physics: const NeverScrollableScrollPhysics(),
      onPageChanged: (index) => navegacionModel.actualizarPaginaSilenciosamente(index),
      children: const [
        Tab1Page(),
        Tab2Page(),
      ],
    );
  }
}

class _NavegacionModel with ChangeNotifier {
  int _paginaActual = 0;

  final PageController _pageController = PageController();
  int get paginaActual => _paginaActual;
  PageController get pageController => _pageController;

  set paginaActual(int valor) {
    _paginaActual = valor;
    _pageController.animateToPage(
      valor,
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeInOut,
    );
    notifyListeners();
  }

  void actualizarPaginaSilenciosamente(int valor) {
    if (_paginaActual != valor) {
      _paginaActual = valor;
      notifyListeners();
    }
  }
}