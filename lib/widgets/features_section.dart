import 'package:flutter/material.dart';
import '../models/netflix_data.dart';
import '../theme/netflix_theme.dart';

class FeaturesSection extends StatelessWidget {
  const FeaturesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 700;
    return Container(
      color: NetflixColors.black,
      padding: EdgeInsets.symmetric(vertical: 48, horizontal: isMobile ? 16 : 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Más motivos para unirte', style: NetflixTextStyles.sectionTitle),
          const SizedBox(height: 24),
          // 2x2 grid on wide screens, single column on narrow
          LayoutBuilder(builder: (context, constraints) {
            final isMobile = constraints.maxWidth < 700;
            final crossCount = isMobile ? 1 : 4;
            final ratio = isMobile ? 1.6 : 0.85;
            return GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: crossCount,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: ratio,
              children: featureCards.map((card) => _FeatureCard(card: card)).toList(),
            );
          }),
        ],
      ),
    );
  }
}
class _FeatureCard extends StatelessWidget {
  final FeatureCard card;
  const _FeatureCard({required this.card});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1A1A2E), Color(0xFF0D0D1A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white10),
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(card.title, style: NetflixTextStyles.cardTitle),
          const SizedBox(height: 12),
          Text(
            card.description,
            style: NetflixTextStyles.cardBody,
            maxLines: 4,
            overflow: TextOverflow.ellipsis,
          ),
          const Spacer(),
          Align(
            alignment: Alignment.bottomRight,
            child: Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF6A0DAD), Color(0xFFE040FB)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(card.icon, color: Colors.white, size: 36),
            ),
          ),
        ],
      ),
    );
  }
}