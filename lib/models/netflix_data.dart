import 'package:flutter/material.dart';

class TrendingItem {
  final String title;
  final int rank;
  final String imagePath;

  const TrendingItem({
    required this.title,
    required this.rank,
    required this.imagePath,
  });
}

class FeatureCard {
  final String title;
  final String description;
  final IconData icon;

  const FeatureCard({
    required this.title,
    required this.description,
    required this.icon,
  });
}

class FaqItem {
  final String question;
  final String answer;

  const FaqItem({required this.question, required this.answer});
}

// ── Static data ──────────────────────────────────────────────────────────────

final List<TrendingItem> trendingItems = [
  TrendingItem(title: 'Intercambiados', rank: 1, imagePath: 'assets/images/image.png'),
  TrendingItem(title: 'Berlín', rank: 2, imagePath: 'assets/images/berlin.jpg'),
  TrendingItem(title: 'Un amor que no se agota', rank: 3, imagePath: 'assets/images/unamor.jpg'),
  TrendingItem(title: 'Ápex', rank: 4, imagePath: 'assets/images/apex.jpg'),
  TrendingItem(title: 'The Wonderfools', rank: 5, imagePath: 'assets/images/the.jpeg'),
  TrendingItem(title: 'Serie 6', rank: 6, imagePath: 'assets/images/one.jpg'),
];

final List<FeatureCard> featureCards = [
  FeatureCard(
    title: 'Disfruta en tu TV',
    description:
        'Ve en smart TV, PlayStation, Xbox, Chromecast, Apple TV, reproductores de Blu-ray y más.',
    icon: Icons.tv_rounded,
  ),
  FeatureCard(
    title: 'Descarga tus series para verlas offline',
    description: 'Guarda tu contenido favorito y siempre tendrás algo que ver.',
    icon: Icons.download_rounded,
  ),
  FeatureCard(
    title: 'Disfruta donde quieras',
    description:
        'Películas y series ilimitadas en tu teléfono, tablet, laptop y TV.',
    icon: Icons.devices_rounded,
  ),
  FeatureCard(
    title: 'Crea perfiles para niños',
    description:
        'Los niños vivirán aventuras con sus personajes favoritos en un espacio diseñado exclusivamente para ellos, gratis con tu membresía.',
    icon: Icons.child_care_rounded,
  ),
];

final List<FaqItem> faqItems = [
  FaqItem(
    question: '¿Qué es Netflix?',
    answer:
        'Netflix es un servicio de streaming que ofrece una amplia variedad de series, películas, documentales y más en miles de dispositivos conectados a internet.',
  ),
  FaqItem(
    question: '¿Cuánto cuesta Netflix?',
    answer:
        'Ve Netflix en tu smartphone, tablet, Smart TV, laptop o dispositivo de streaming, todo por una tarifa mensual fija. Los planes van desde S/ 28.90 al mes.',
  ),
  FaqItem(
    question: '¿Dónde puedo ver Netflix?',
    answer:
        'Ve donde quieras, cuando quieras. Inicia sesión con tu cuenta de Netflix para ver al instante en netflix.com desde tu computadora personal o en cualquier dispositivo conectado a internet.',
  ),
  FaqItem(
    question: '¿Cómo puedo cancelar?',
    answer:
        'Netflix es flexible. No hay contratos molestos ni compromisos. Puedes cancelar tu cuenta fácilmente en línea con dos clics.',
  ),
  FaqItem(
    question: '¿Qué puedo ver en Netflix?',
    answer:
        'Netflix tiene una extensa biblioteca de largometrajes, documentales, series, anime y originales de Netflix.',
  ),
  FaqItem(
    question: '¿Netflix es bueno para los niños?',
    answer:
        'La experiencia de Netflix para niños está incluida en tu membresía para que los más chicos disfruten de series y películas aptas para ellos.',
  ),
];