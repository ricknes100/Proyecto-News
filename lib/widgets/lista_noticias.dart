import 'package:flutter/material.dart';
import 'package:news_app/models/news_model.dart';
import 'package:news_app/pages/detalle_noticia_page.dart';

class ListaNoticias extends StatelessWidget {
  final List<Article> noticias;

  const ListaNoticias({required this.noticias, super.key});

  @override
  Widget build(BuildContext context) {
    if (noticias.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text('No hay noticias disponibles'),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      itemCount: noticias.length,
      itemBuilder: (BuildContext context, int index) {
        return _TarjetaNoticia(noticia: noticias[index], index: index);
      },
    );
  }
}

class _TarjetaNoticia extends StatelessWidget {
  final Article noticia;
  final int index;

  const _TarjetaNoticia({required this.noticia, required this.index});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 1,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetalleNoticiaPage(noticia: noticia, index: index),
            ),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _TarjetaImagen(noticia: noticia, index: index),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _TarjetaFuente(noticia: noticia),
                  const SizedBox(height: 6),
                  _TarjetaTitulo(noticia: noticia),
                  const SizedBox(height: 6),
                  _TarjetaBody(noticia: noticia),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TarjetaImagen extends StatelessWidget {
  final Article noticia;
  final int index;

  const _TarjetaImagen({required this.noticia, required this.index});

  @override
  Widget build(BuildContext context) {
    if (noticia.urlToImage == null) {
      return AspectRatio(
        aspectRatio: 16 / 9,
        child: Icon(
          Icons.image_not_supported_outlined,
          size: 40,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      );
    }

    return AspectRatio(
      aspectRatio: 16 / 9,
      child: Image.network(
        noticia.urlToImage!,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, progress) {
          if (progress == null) return child;
          return const Center(
            child: SizedBox(
              width: 28,
              height: 28,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          );
        },
        errorBuilder: (context, error, stackTrace) {
          return Icon(
            Icons.broken_image_outlined,
            size: 40,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          );
        },
      ),
    );
  }
}

class _TarjetaFuente extends StatelessWidget {
  final Article noticia;

  const _TarjetaFuente({required this.noticia});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Icon(
          Icons.newspaper,
          size: 14,
          color: theme.colorScheme.primary,
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            noticia.source?.name ?? 'Fuente desconocida',
            style: theme.textTheme.labelMedium?.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.w600,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

class _TarjetaTitulo extends StatelessWidget {
  final Article noticia;

  const _TarjetaTitulo({required this.noticia});

  @override
  Widget build(BuildContext context) {
    return Text(
      noticia.title ?? 'Sin título',
      style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
            height: 1.3,
          ),
      maxLines: 3,
      overflow: TextOverflow.ellipsis,
    );
  }
}

class _TarjetaBody extends StatelessWidget {
  final Article noticia;

  const _TarjetaBody({required this.noticia});

  @override
  Widget build(BuildContext context) {
    final descripcion = noticia.description;
    if (descripcion == null || descripcion.isEmpty) {
      return const SizedBox.shrink();
    }

    return Text(
      descripcion,
      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
            height: 1.4,
          ),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
  }
}