import 'package:flutter/material.dart';

class GuideItem {
  final String titleEn;
  final String titleFr;
  final String bodyEn;
  final String bodyFr;
  final IconData icon;
  final bool isPro;

  const GuideItem({
    required this.titleEn,
    required this.titleFr,
    required this.bodyEn,
    required this.bodyFr,
    required this.icon,
    this.isPro = false,
  });
}

class GuidesData {
  static List<GuideItem> forCategory(String key) {
    switch (key) {
      case 'poultry':
        return const [
          GuideItem(
            titleEn: 'Broiler Litter & Ventilation',
            titleFr: 'Litière et ventilation des poulets de chair',
            bodyEn: 'Keep bedding dry and refresh airflow daily to prevent ammonia buildup.',
            bodyFr: 'Gardez la litière sèche et renouvelez l’air chaque jour pour éviter l’ammoniac.',
            icon: Icons.egg_alt,
          ),
        ];
      case 'fish':
        return const [
          GuideItem(
            titleEn: 'Catfish Stocking & Feed',
            titleFr: 'Mise en charge et alimentation des silures',
            bodyEn: 'Adjust daily rations to water temperature and monitor dissolved oxygen.',
            bodyFr: 'Ajustez les rations selon la température de l’eau et surveillez l’oxygène.',
            icon: Icons.water,
          ),
        ];
      case 'crops':
        return const [
          GuideItem(
            titleEn: 'Ginger & Soil Prep',
            titleFr: 'Gingembre et préparation du sol',
            bodyEn: 'Use well-drained loamy ridges and mulch early to retain moisture.',
            bodyFr: 'Utilisez des billons bien drainés et paillez tôt pour garder l’humidité.',
            icon: Icons.eco,
          ),
        ];
      default:
        return const [
          GuideItem(
            titleEn: 'Farm Record Basics',
            titleFr: 'Bases du suivi agricole',
            bodyEn: 'Log feed bags, mortality, and sales weekly to track unit margins.',
            bodyFr: 'Notez sacs d’aliments, mortalité et ventes chaque semaine.',
            icon: Icons.menu_book,
          ),
        ];
    }
  }
}
