import 'package:flutter/material.dart';
import '../widgets/hero_banner.dart';
import '../widgets/trending_section.dart';
import '../widgets/features_section.dart';
import '../widgets/faq_section.dart';
import '../widgets/footer.dart';

class NetflixLandingScreen extends StatelessWidget {
  const NetflixLandingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Column(
          children: const [
            // 1. Hero con fondo de posters + email CTA
            HeroBanner(),

            // 2. Separador rojo/oscuro
            _SectionDivider(),

            // 3. Tendencias con números grandes
            TrendingSection(),

            _SectionDivider(),

            // 4. Cards de características
            FeaturesSection(),

            _SectionDivider(),

            // 5. FAQ acordeón + segundo CTA email
            FaqSection(),

            _SectionDivider(),

            // 6. Footer con links
            NetflixFooter(),
          ],
        ),
      ),
    );
  }
}

class _SectionDivider extends StatelessWidget {
  const _SectionDivider();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 8,
      color: const Color(0xFF222222),
    );
  }
}