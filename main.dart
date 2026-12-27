import 'package:flutter/material.dart';

void main() => runApp(const MakeFarmingEasyApp());

class MakeFarmingEasyApp extends StatefulWidget {
  const MakeFarmingEasyApp({super.key});
  @override
  State<MakeFarmingEasyApp> createState() => _MakeFarmingEasyAppState();
}

class _MakeFarmingEasyAppState extends State<MakeFarmingEasyApp> {
  bool french = false;
  int selected = 0;

  String t(String en, String fr) => french ? fr : en;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Make Farming Easy',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF176B3A)),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F8F4),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF176B3A),
          foregroundColor: Colors.white,
        ),
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('MAKE FARMING EASY',
              style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: .5)),
          actions: [
            TextButton(
              onPressed: () => setState(() => french = !french),
              child: Text(french ? 'EN' : 'FR',
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
        body: IndexedStack(
          index: selected,
          children: [
            _home(),
            _farmTools(),
            _learning(),
            _assistant(),
            _profile(),
          ],
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: selected,
          onDestinationSelected: (i) => setState(() => selected = i),
          destinations: [
            NavigationDestination(icon: const Icon(Icons.home_outlined), label: t('Home', 'Accueil')),
            NavigationDestination(icon: const Icon(Icons.agriculture_outlined), label: t('Farm', 'Ferme')),
            NavigationDestination(icon: const Icon(Icons.menu_book_outlined), label: t('Learn', 'Apprendre')),
            NavigationDestination(icon: const Icon(Icons.smart_toy_outlined), label: t('AI Help', 'Aide IA')),
            NavigationDestination(icon: const Icon(Icons.person_outline), label: t('Profile', 'Profil')),
          ],
        ),
      ),
    );
  }

  Widget _home() => ListView(
    padding: const EdgeInsets.all(16),
    children: [
      Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [Color(0xFF176B3A), Color(0xFF31965A)]),
          borderRadius: BorderRadius.circular(22),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(t('Grow smarter. Farm better.', 'Produisez mieux. Cultivez intelligemment.'),
              style: const TextStyle(color: Colors.white, fontSize: 23, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(t('Practical tools and knowledge for every farmer.',
              'Des outils et connaissances pratiques pour chaque agriculteur.'),
              style: const TextStyle(color: Colors.white70)),
          const SizedBox(height: 18),
          FilledButton.tonal(
            onPressed: () => setState(() => selected = 3),
            child: Text(t('Ask the farming assistant', 'Consulter l’assistant agricole')),
          ),
        ]),
      ),
      const SizedBox(height: 20),
      Text(t('Explore agriculture', 'Explorer l’agriculture'),
          style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
      const SizedBox(height: 12),
      GridView.count(
        crossAxisCount: 2, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
        crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 1.25,
        children: [
          _tile(Icons.grass, t('Crop farming', 'Cultures végétales'), t('Field planning and crop records', 'Planification et suivi des cultures')),
          _tile(Icons.set_meal, t('Fish farming', 'Pisciculture'), t('Stocking, feeding and growth', 'Alevinage, alimentation et croissance')),
          _tile(Icons.egg_alt, t('Poultry', 'Aviculture'), t('Brooding and flock management', 'Démarrage et gestion des bandes')),
          _tile(Icons.pets, t('Livestock', 'Élevage'), t('Animal care and production', 'Soins et production animale')),
        ],
      ),
      const SizedBox(height: 18),
      _sectionCard(Icons.insights, t('Farm accountability', 'Gestion de la ferme'),
          t('Track activities, inputs, expenses and production in one place.',
              'Suivez les activités, intrants, dépenses et productions au même endroit.')),
      _sectionCard(Icons.health_and_safety, t('Disease awareness', 'Santé des cultures et animaux'),
          t('Learn warning signs and prepare useful information for an expert.',
              'Apprenez à reconnaître les signes et préparez les informations utiles pour un spécialiste.')),
    ],
  );

  Widget _farmTools() => _page(
    t('Farm management', 'Gestion agricole'),
    t('Organise your farm activities and keep reliable records.',
        'Organisez les activités de votre ferme et conservez des données fiables.'),
    [
      _sectionCard(Icons.event_note, t('Activity log', 'Journal des activités'), t('Record daily work, observations and tasks.', 'Enregistrez le travail quotidien, les observations et les tâches.')),
      _sectionCard(Icons.scale, t('Production records', 'Registres de production'), t('Track harvests, animal growth, mortality and sales.', 'Suivez les récoltes, la croissance, la mortalité et les ventes.')),
      _sectionCard(Icons.payments, t('Expenses and inputs', 'Dépenses et intrants'), t('Record feed, seed, fertilizer, medicine and labour costs.', 'Enregistrez les coûts des aliments, semences, engrais, médicaments et main-d’œuvre.')),
      _sectionCard(Icons.calculate, t('Farm calculators', 'Calculateurs agricoles'), t('Tools for stocking density, feed conversion and costs are planned.', 'Outils prévus pour la densité, l’indice de conversion et les coûts.')),
    ]);

  Widget _learning() => _page(
    t('Agricultural academy', 'Académie agricole'),
    t('Practical learning resources for beginners and experienced farmers.',
        'Des ressources pratiques pour débutants et agriculteurs expérimentés.'),
    [
      _sectionCard(Icons.menu_book, t('Production guides', 'Guides de production'), t('Step-by-step crop, poultry, fish and livestock guides.', 'Guides étape par étape pour les cultures, volailles, poissons et animaux.')),
      _sectionCard(Icons.vaccines, t('Health and vaccination', 'Santé et vaccination'), t('Learn prevention principles and discuss schedules with qualified professionals.', 'Apprenez les principes de prévention et validez les programmes avec des professionnels qualifiés.')),
      _sectionCard(Icons.video_library, t('Lessons and demonstrations', 'Leçons et démonstrations'), t('Video and illustrated lessons will be added in future releases.', 'Des leçons vidéo et illustrées seront ajoutées dans les prochaines versions.')),
    ]);

  Widget _assistant() => _page(
    t('AI farming assistant', 'Assistant agricole IA'),
    t('Ask questions about farming. This starter version provides educational guidance only.',
        'Posez vos questions agricoles. Cette première version fournit uniquement des conseils éducatifs.'),
    [
      _sectionCard(Icons.chat_bubble_outline, t('Ask a question', 'Poser une question'), t('AI connection is not configured yet. Connect a secure AI service before enabling live answers.', 'La connexion IA n’est pas encore configurée. Connectez un service IA sécurisé avant d’activer les réponses en direct.')),
      _sectionCard(Icons.image_search, t('Disease image analysis', 'Analyse d’images de maladies'), t('Image diagnosis requires a validated model and should not replace expert confirmation.', 'Le diagnostic par image nécessite un modèle validé et ne remplace pas l’avis d’un expert.')),
    ]);

  Widget _profile() => _page(
    t('Farmer profile', 'Profil agriculteur'),
    t('Your farm identity and preferences will be managed here.',
        'Votre identité agricole et vos préférences seront gérées ici.'),
    [
      _sectionCard(Icons.account_circle, t('Account', 'Compte'), t('Authentication and cloud synchronisation are not configured in this starter build.', 'L’authentification et la synchronisation cloud ne sont pas configurées dans cette version initiale.')),
      _sectionCard(Icons.language, t('Language', 'Langue'), t('Use EN / FR in the top-right corner to switch language.', 'Utilisez EN / FR en haut à droite pour changer de langue.')),
      _sectionCard(Icons.lock_outline, t('Privacy and safety', 'Confidentialité et sécurité'), t('Do not enter passwords, payment details or sensitive farm records into this demo.', 'Ne saisissez pas de mots de passe, données de paiement ou dossiers sensibles dans cette démo.')),
    ]);

  Widget _page(String title, String subtitle, List<Widget> cards) => ListView(
    padding: const EdgeInsets.all(16),
    children: [
      Text(title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
      const SizedBox(height: 6),
      Text(subtitle, style: TextStyle(color: Colors.grey.shade700)),
      const SizedBox(height: 18),
      ...cards,
    ],
  );

  Widget _tile(IconData icon, String title, String subtitle) => Card(
    elevation: 0,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
    child: Padding(
      padding: const EdgeInsets.all(14),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
        Icon(icon, size: 30, color: const Color(0xFF176B3A)),
        const SizedBox(height: 8),
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(subtitle, style: TextStyle(fontSize: 11, color: Colors.grey.shade700)),
      ]),
    ),
  );

  Widget _sectionCard(IconData icon, String title, String body) => Card(
    elevation: 0,
    margin: const EdgeInsets.only(bottom: 10),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    child: ListTile(
      contentPadding: const EdgeInsets.all(14),
      leading: CircleAvatar(backgroundColor: const Color(0xFFE4F2E8), child: Icon(icon, color: const Color(0xFF176B3A))),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Padding(padding: const EdgeInsets.only(top: 5), child: Text(body)),
    ),
  );
}
