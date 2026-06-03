import 'package:flutter/material.dart';
import '../models/netflix_data.dart';
import '../theme/netflix_theme.dart';

class TrendingSection extends StatefulWidget {
  const TrendingSection({super.key});

  @override
  State<TrendingSection> createState() => _TrendingSectionState();
}

class _TrendingSectionState extends State<TrendingSection> {
  final ScrollController _scrollController = ScrollController();
  bool _canScrollLeft = false;
  bool _canScrollRight = true;
  double _cardWidth = 220;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_updateArrows);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_updateArrows);
    _scrollController.dispose();
    super.dispose();
  }

  void _updateArrows() {
    setState(() {
      _canScrollLeft = _scrollController.offset > 0;
      _canScrollRight =
          _scrollController.offset < _scrollController.position.maxScrollExtent;
    });
  }

  void _scrollBy(double amount) {
    _scrollController.animateTo(
      (_scrollController.offset + amount).clamp(
        0,
        _scrollController.position.maxScrollExtent,
      ),
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: NetflixColors.black,
      padding: const EdgeInsets.symmetric(vertical: 48),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 40),
            child: Text('Tendencias', style: NetflixTextStyles.sectionTitle),
          ),
          const SizedBox(height: 24),

          LayoutBuilder(
            builder: (context, constraints) {
              final isMobile = constraints.maxWidth < 700;
              _cardWidth = constraints.maxWidth / (isMobile ? 3 : 5);
              final cardHeight = isMobile ? 210.0 : 300.0;
              return SizedBox(
                height: cardHeight,
                child: Stack(
                  children: [
                    ListView.builder(
                      controller: _scrollController,
                      scrollDirection: Axis.horizontal,
                      itemCount: trendingItems.length,
                      itemBuilder: (context, i) {
                        return _TrendingCard(
                          item: trendingItems[i],
                          cardWidth: _cardWidth,
                          cardHeight: cardHeight,
                        );
                      },
                    ),

                    // Flecha izquierda
                    if (_canScrollLeft)
                      Positioned(
                        left: 0,
                        top: 0,
                        bottom: 0,
                        child: _ArrowButton(
                          icon: Icons.chevron_left,
                          onTap: () => _scrollBy(-_cardWidth),
                        ),
                      ),

                    // Flecha derecha
                    if (_canScrollRight)
                      Positioned(
                        right: 0,
                        top: 0,
                        bottom: 0,
                        child: _ArrowButton(
                          icon: Icons.chevron_right,
                          onTap: () => _scrollBy(_cardWidth),
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _ArrowButton extends StatefulWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _ArrowButton({required this.icon, required this.onTap});

  @override
  State<_ArrowButton> createState() => _ArrowButtonState();
}

class _ArrowButtonState extends State<_ArrowButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: 48,
          color: _hovered
              ? Colors.black.withValues(alpha: 0.75)
              : Colors.black.withValues(alpha: 0.45),
          child: Icon(
            widget.icon,
            color: Colors.white,
            size: 36,
          ),
        ),
      ),
    );
  }
}

class _TrendingCard extends StatelessWidget {
  final TrendingItem item;
  final double cardWidth;
  final double cardHeight;
  const _TrendingCard({required this.item, required this.cardWidth, required this.cardHeight});

  @override
  Widget build(BuildContext context) {
    final numSize = (cardHeight * 0.60).clamp(90.0, 140.0);
    final leftOffset = (cardWidth * 0.18).clamp(40.0, 55.0);

    return SizedBox(
      width: cardWidth,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Card image — shifted right to make room for the number
          Positioned(
            left: leftOffset,
            top: 0,
            right: 0,
            bottom: 0,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: Image.asset(item.imagePath, fit: BoxFit.cover),
            ),
          ),

          // Netflix N badge
          Positioned(
            left: leftOffset + 5,
            top: 8,
            child: Container(
              width: 24,
              height: 24,
              decoration: const BoxDecoration(
                color: NetflixColors.red,
                shape: BoxShape.circle,
              ),
              child: const Center(
                child: Text(
                  'N',
                  style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w900),
                ),
              ),
            ),
          ),

          // Rank number — outline layer
          Positioned(
            left: 0,
            bottom: -8,
            child: Text(
              '${item.rank}',
              style: TextStyle(
                fontSize: numSize,
                fontWeight: FontWeight.w900,
                height: 1,
                shadows: const [
                  Shadow(offset: Offset(-2, -2), color: Colors.white24),
                  Shadow(offset: Offset(2, -2), color: Colors.white24),
                  Shadow(offset: Offset(-2, 2), color: Colors.white24),
                  Shadow(offset: Offset(2, 2), color: Colors.white24),
                ],
                foreground: Paint()
                  ..style = PaintingStyle.stroke
                  ..strokeWidth = 3
                  ..color = Colors.white24,
              ),
            ),
          ),

          // Rank number — fill layer
          Positioned(
            left: 0,
            bottom: -8,
            child: Text(
              '${item.rank}',
              style: TextStyle(
                color: NetflixColors.black,
                fontSize: numSize,
                fontWeight: FontWeight.w900,
                height: 1,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
