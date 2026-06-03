import 'package:flutter/material.dart';
import '../theme/netflix_theme.dart';

class NetflixFooter extends StatelessWidget {
  const NetflixFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final footerLinks = [
      ['Preguntas frecuentes', 'Centro de ayuda', 'Cuenta', 'Prensa'],
      ['Relaciones con inversionistas', 'Empleo', 'Canjear tarjetas de regalo', 'Comprar tarjetas de regalo'],
      ['Formas de ver', 'Términos de uso', 'Privacidad', 'Preferencias de cookies'],
      ['Información corporativa', 'Contáctanos', 'Prueba de velocidad', 'Avisos legales'],
      ['Solo en Netflix', '', '', ''],
    ];

    final isMobile = MediaQuery.of(context).size.width < 700;
    final hPad = isMobile ? 16.0 : 40.0;

    return Container(
      color: NetflixColors.black,
      padding: EdgeInsets.symmetric(horizontal: hPad, vertical: 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Divider top
          const Divider(color: Color(0xFF404040), thickness: 1),
          const SizedBox(height: 24),

          // Phone
          RichText(
            text: const TextSpan(
              text: '¿Preguntas? Llama al ',
              style: TextStyle(color: Color(0xFF737373), fontSize: 14),
              children: [
                TextSpan(
                  text: '0 800 55821',
                  style: TextStyle(
                    color: Color(0xFF737373),
                    fontSize: 14,
                    decoration: TextDecoration.underline,
                    decorationColor: Color(0xFF737373),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Links grid
          LayoutBuilder(builder: (context, constraints) {
            final cols = constraints.maxWidth > 500 ? 4 : 1;
            final maxRows = footerLinks.length;

            if (cols == 1) {
              final allLinks = footerLinks
                  .expand((row) => row)
                  .where((l) => l.isNotEmpty)
                  .toList();
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: allLinks
                    .map((link) => Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: GestureDetector(
                            onTap: () {},
                            child: Text(link, style: NetflixTextStyles.footerLink),
                          ),
                        ))
                    .toList(),
              );
            }

            return Wrap(
              children: List.generate(
                cols,
                (col) => SizedBox(
                  width: constraints.maxWidth / cols,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: List.generate(maxRows, (row) {
                      final link = col < footerLinks[row].length ? footerLinks[row][col] : '';
                      if (link.isEmpty) return const SizedBox(height: 16);
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: GestureDetector(
                          onTap: () {},
                          child: Text(link, style: NetflixTextStyles.footerLink),
                        ),
                      );
                    }),
                  ),
                ),
              ),
            );
          }),

          const SizedBox(height: 24),

          // Language selector
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFF737373)),
              borderRadius: BorderRadius.circular(3),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: const [
                Icon(Icons.language, color: Color(0xFF737373), size: 16),
                SizedBox(width: 8),
                Text('Español', style: TextStyle(color: Color(0xFF737373), fontSize: 14)),
                SizedBox(width: 8),
                Icon(Icons.arrow_drop_down, color: Color(0xFF737373), size: 18),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // reCaptcha notice
          const Text(
            'Esta página está protegida por Google reCAPTCHA para comprobar que no eres un robot.',
            style: TextStyle(color: Color(0xFF737373), fontSize: 12),
          ),
        ],
      ),
    );
  }
}