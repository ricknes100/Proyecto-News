import 'package:flutter/material.dart';
import 'package:news_app/models/news_model.dart';

class DetalleNoticiaPage extends StatelessWidget {
  final Article noticia;
  final int index;

  const DetalleNoticiaPage({
    required this.noticia,
    required this.index,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          noticia.source?.name ?? 'Noticia',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildImagen(theme),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.newspaper,
                        size: 16,
                        color: theme.colorScheme.primary,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          noticia.source?.name ?? 'Fuente desconocida',
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: theme.colorScheme.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      if (noticia.publishedAt != null)
                        Text(
                          _formatearFecha(noticia.publishedAt!),
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    noticia.title ?? 'Sin título',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      height: 1.3,
                    ),
                  ),
                  if (noticia.author != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      'Por ${noticia.author}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontStyle: FontStyle.italic,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                  const Divider(height: 32),
                  if (noticia.description != null) ...[
                    Text(
                      noticia.description!,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                  if (noticia.content != null)
                    Text(
                      _limpiarContenido(noticia.content!),
                      style: theme.textTheme.bodyMedium?.copyWith(height: 1.6),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImagen(ThemeData theme) {
    if (noticia.urlToImage == null) {
      return Container(
        height: 220,
        width: double.infinity,
        color: theme.colorScheme.surfaceVariant,
        child: Icon(
          Icons.image_not_supported_outlined,
          size: 50,
          color: theme.colorScheme.onSurfaceVariant,
        ),
      );
    }

    return SizedBox(
      height: 220,
      width: double.infinity,
      child: Image.network(
        noticia.urlToImage!,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => Icon(
          Icons.broken_image_outlined,
          size: 50,
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }

  String _limpiarContenido(String content) {
    final index = content.indexOf('[+');
    if (index != -1) {
      return content.substring(0, index).trim();
    }
    return content;
  }

  String _formatearFecha(DateTime fecha) {
    return '${fecha.day}/${fecha.month}/${fecha.year}';
  }
}
