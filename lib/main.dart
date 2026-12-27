
import 'package:flutter/material.dart';

void main() {
  runApp(const MakeFarmingEasyApp());
}

class MakeFarmingEasyApp extends StatefulWidget {
  const MakeFarmingEasyApp({super.key});

  @override
  State<MakeFarmingEasyApp> createState() =>
      _MakeFarmingEasyAppState();
}

class _MakeFarmingEasyAppState extends State<MakeFarmingEasyApp> {
  bool isFrench = false;
  int selectedIndex = 0;

  String tr(String en, String fr) => isFrench ? fr : en;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Make Farming Easy',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF176B3A),
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F8F4),
      ),
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xFF176B3A),
          foregroundColor: Colors.white,
          title: const Text(
            'MAKE FARMING EASY',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          actions: [
            TextButton(
              onPressed: () {
                setState(() => isFrench = !isFrench);
              },
              child: Text(
                isFrench ? 'EN' : 'FR',
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
        body: IndexedStack(
          index: selectedIndex,
          children: [
            homePage(),
            farmPage(),
            learningPage(),
            assistantPage(),
            profilePage(),
          ],
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: selectedIndex,
          onDestinationSelected: (index) {
            setState(() => selectedIndex = index);
          },
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.home),
              label: tr('Home', 'Accueil'),
            ),
            NavigationDestination(
              icon: const Icon(Icons.agriculture),
              label: tr('Farm', 'Ferme'),
            ),
            NavigationDestination(
              icon: const Icon(Icons.menu_book),
              label: tr('Learn', 'Apprendre'),
            ),
            NavigationDestination(
              icon: const Icon(Icons.smart_toy),
              label: tr('AI Help', 'Aide IA'),
            ),
            NavigationDestination(
              icon: const Icon(Icons.person),
              label: tr('Profile', 'Profil'),
            ),
          ],
        ),
      ),
    );
  }

  Widget homePage() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [
                Color(0xFF176B3A),
                Color(0xFF31965A),
              ],
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                tr(
                  'Grow smarter. Farm better.',
                  'Produisez mieux. Cultivez intelligemment.',
                ),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                tr(
                  'Practical agricultural tools for every farmer.',
                  'Des outils agricoles pratiques pour tous.',
                ),
                style: const TextStyle(color: Colors.white),
              ),
              const SizedBox(height: 18),
              FilledButton.tonal(
                onPressed: () {
                  setState(() => selectedIndex = 3);
                },
                child: Text(tr('Ask AI Assistant', 'Consulter l’IA')),
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        Text(
          tr('Explore Agriculture', 'Explorer l’agriculture'),
          style: const TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.15,
          children: [
            farmTile(Icons.grass, 'Crop Farming', 'Cultures végétales'),
            farmTile(Icons.set_meal, 'Fish Farming', 'Pisciculture'),
            farmTile(Icons.egg_alt, 'Poultry', 'Aviculture'),
            farmTile(Icons.pets, 'Livestock', 'Élevage'),
          ],
        ),
        const SizedBox(height: 18),
        informationCard(
          Icons.analytics,
          tr('Farm Management', 'Gestion agricole'),
          tr(
            'Manage farm activities, expenses and production.',
            'Gérez les activités, dépenses et productions.',
          ),
        ),
        informationCard(
          Icons.health_and_safety,
          tr('Disease Awareness', 'Santé agricole'),
          tr(
            'Learn about common crop and animal diseases.',
            'Découvrez les maladies courantes des cultures et animaux.',
          ),
        ),
      ],
    );
  }

  Widget farmTile(IconData icon, String en, String fr) {
    return Card(
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 38, color: const Color(0xFF176B3A)),
            const SizedBox(height: 10),
            Text(
              tr(en, fr),
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  Widget farmPage() {
    return page(
      tr('Farm Management', 'Gestion agricole'),
      [
        informationCard(
          Icons.event_note,
          tr('Activity Records', 'Journal des activités'),
          tr('Record daily farm activities.', 'Enregistrez les activités quotidiennes.'),
        ),
        informationCard(
          Icons.payments,
          tr('Expenses', 'Dépenses'),
          tr('Track farm expenses and costs.', 'Suivez les dépenses de la ferme.'),
        ),
        informationCard(
          Icons.scale,
          tr('Production Records', 'Registres de production'),
          tr('Monitor production and growth.', 'Suivez la production et la croissance.'),
        ),
        informationCard(
          Icons.calculate,
          tr('Farm Calculators', 'Calculateurs agricoles'),
          tr('Agricultural calculations and planning tools.', 'Outils de calcul et de planification agricole.'),
        ),
      ],
    );
  }

  Widget learningPage() {
    return page(
      tr('Agricultural Academy', 'Académie agricole'),
      [
        informationCard(
          Icons.menu_book,
          tr('Production Guides', 'Guides de production'),
          tr('Learn crop, fish, poultry and livestock farming.', 'Apprenez les cultures, la pisciculture, l’aviculture et l’élevage.'),
        ),
        informationCard(
          Icons.vaccines,
          tr('Vaccination Guides', 'Guides de vaccination'),
          tr('Educational animal health information.', 'Informations éducatives sur la santé animale.'),
        ),
        informationCard(
          Icons.video_library,
          tr('Video Lessons', 'Cours vidéo'),
          tr('Practical agricultural lessons.', 'Cours agricoles pratiques.'),
        ),
      ],
    );
  }

  Widget assistantPage() {
    return page(
      tr('AI Farming Assistant', 'Assistant agricole IA'),
      [
        informationCard(
          Icons.smart_toy,
          tr('Agricultural Assistant', 'Assistant agricole'),
          tr(
            'AI connection will be added after secure service configuration.',
            'La connexion IA sera ajoutée après configuration sécurisée.',
          ),
        ),
        informationCard(
          Icons.image_search,
          tr('Disease Detection', 'Détection des maladies'),
          tr(
            'Image-based disease analysis is planned for a future release.',
            'L’analyse des maladies par image est prévue dans une prochaine version.',
          ),
        ),
      ],
    );
  }

  Widget profilePage() {
    return page(
      tr('Farmer Profile', 'Profil agriculteur'),
      [
        informationCard(
          Icons.account_circle,
          tr('My Account', 'Mon compte'),
          tr('Farmer account settings.', 'Paramètres du compte agriculteur.'),
        ),
        informationCard(
          Icons.language,
          tr('Language', 'Langue'),
          tr('Switch between English and French.', 'Passez du français à l’anglais.'),
        ),
        informationCard(
          Icons.lock,
          tr('Privacy', 'Confidentialité'),
          tr('Account and data protection.', 'Protection du compte et des données.'),
        ),
      ],
    );
  }

  Widget page(String title, List<Widget> children) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 18),
        ...children,
      ],
    );
  }

  Widget informationCard(
    IconData icon,
    String title,
    String description,
  ) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.all(14),
        leading: CircleAvatar(
          backgroundColor: const Color(0xFFE4F2E8),
          child: Icon(icon, color: const Color(0xFF176B3A)),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Text(description),
        ),
      ),
    );
  }
}
