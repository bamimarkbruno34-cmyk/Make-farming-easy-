import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'data/guides_data.dart';

void main() => runApp(const MakeFarmingEasy());

const green = Color(0xFF176B3A);
const String kBackendUrl = String.fromEnvironment('BACKEND_URL', defaultValue: '');

class MakeFarmingEasy extends StatefulWidget {
  const MakeFarmingEasy({super.key});

  @override
  State<MakeFarmingEasy> createState() => _MakeFarmingEasyState();
}

class _MakeFarmingEasyState extends State<MakeFarmingEasy> {
  bool french = false;
  bool isPro = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Make Farming Easy',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: green),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F8F4),
      ),
      home: MainPage(
        french: french,
        isPro: isPro,
        onToggleLang: () => setState(() => french = !french),
        onSetLang: (v) => setState(() => french = v),
        onActivatePro: () => setState(() => isPro = true),
      ),
    );
  }
}

class MainPage extends StatefulWidget {
  final bool french;
  final bool isPro;
  final VoidCallback onToggleLang;
  final ValueChanged<bool> onSetLang;
  final VoidCallback onActivatePro;

  const MainPage({
    super.key,
    required this.french,
    required this.isPro,
    required this.onToggleLang,
    required this.onSetLang,
    required this.onActivatePro,
  });

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int selected = 0;
  final activities = <String>[];

  String t(String en, String fr) => widget.french ? fr : en;

  void _openPro() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProUpgradePage(
          french: widget.french,
          isPro: widget.isPro,
          onActivatePro: () {
            widget.onActivatePro();
            Navigator.pop(context);
          },
        ),
      ),
    );
  }

  void _openGuide(String key) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => GuideDetailPage(
          guideKey: key,
          french: widget.french,
          isPro: widget.isPro,
          onRequestPro: _openPro,
        ),
      ),
    );
  }

  void _openCalculator() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => CalculatorPage(french: widget.french)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      home(),
      farm(),
      academy(),
      AssistantPage(french: widget.french, isPro: widget.isPro),
      profile(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Text('MAKE FARMING EASY', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            if (widget.isPro) ...[
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(color: Colors.amber, borderRadius: BorderRadius.circular(6)),
                child: const Text('PRO', style: TextStyle(color: Colors.black, fontSize: 10, fontWeight: FontWeight.bold)),
              ),
            ],
          ],
        ),
        backgroundColor: green,
        foregroundColor: Colors.white,
        actions: [
          TextButton(
            onPressed: widget.onToggleLang,
            child: Text(
              widget.french ? 'EN' : 'FR',
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
      drawer: _drawer(),
      body: IndexedStack(index: selected, children: screens),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selected,
        onDestinationSelected: (value) => setState(() => selected = value),
        destinations: [
          NavigationDestination(icon: const Icon(Icons.home), label: t('Home', 'Accueil')),
          NavigationDestination(icon: const Icon(Icons.agriculture), label: t('Farm', 'Ferme')),
          NavigationDestination(icon: const Icon(Icons.menu_book), label: t('Learn', 'Apprendre')),
          NavigationDestination(icon: const Icon(Icons.smart_toy), label: t('Assistant', 'Assistant')),
          NavigationDestination(icon: const Icon(Icons.person), label: t('Profile', 'Profil')),
        ],
      ),
    );
  }

  Widget _drawer() => Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: green),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const Icon(Icons.eco, color: Colors.white, size: 34),
                  const SizedBox(height: 8),
                  Text(
                    widget.isPro ? 'Make Farming Easy PRO' : 'Make Farming Easy',
                    style: const TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    t('Your agricultural companion', 'Votre compagnon agricole'),
                    style: const TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.workspace_premium, color: Colors.amber),
              title: Text(widget.isPro ? t('VIP Pro Active', 'VIP Pro Actif') : t('Upgrade to Pro (VIP)', 'Passer à Pro (VIP)')),
              onTap: () {
                Navigator.pop(context);
                _openPro();
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.grass),
              title: Text(t('Crop farming', 'Cultures végétales')),
              onTap: () {
                Navigator.pop(context);
                _openGuide('crop');
              },
            ),
            ListTile(
              leading: const Icon(Icons.set_meal),
              title: Text(t('Fish farming', 'Pisciculture')),
              onTap: () {
                Navigator.pop(context);
                _openGuide('fish');
              },
            ),
            ListTile(
              leading: const Icon(Icons.egg_alt),
              title: Text(t('Poultry farming', 'Aviculture')),
              onTap: () {
                Navigator.pop(context);
                _openGuide('poultry');
              },
            ),
            ListTile(
              leading: const Icon(Icons.calculate),
              title: Text(t('Farm calculators', 'Calculateurs agricoles')),
              onTap: () {
                Navigator.pop(context);
                _openCalculator();
              },
            ),
            const Divider(),
            SwitchListTile(
              secondary: const Icon(Icons.language),
              title: Text(t('French Language', 'Langue Française')),
              value: widget.french,
              onChanged: widget.onSetLang,
            ),
          ],
        ),
      );

  Widget home() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(color: green, borderRadius: BorderRadius.circular(20)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                t('Grow smarter. Farm better.', 'Produisez mieux. Cultivez intelligemment.'),
                style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              const SizedBox(height: 10),
              Text(
                t('Your agricultural companion for better production.', 'Votre compagnon agricole pour une meilleure production.'),
                style: const TextStyle(color: Colors.white),
              ),
              if (!widget.isPro) ...[
                const SizedBox(height: 14),
                FilledButton.tonal(
                  onPressed: _openPro,
                  child: Text(t('Unlock Make Farming Easy PRO', 'Débloquer Make Farming Easy PRO')),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 20),
        Text(t('Explore agriculture', 'Explorer l’agriculture'), style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        _tileCard(t('Crop farming', 'Cultures végétales'), Icons.grass, () => _openGuide('crop')),
        _tileCard(t('Fish farming', 'Pisciculture'), Icons.set_meal, () => _openGuide('fish')),
        _tileCard(t('Poultry farming', 'Aviculture'), Icons.egg_alt, () => _openGuide('poultry')),
        _tileCard(t('Livestock farming', 'Élevage'), Icons.pets, () => _openGuide('livestock')),
        _tileCard(t('Farm calculators', 'Calculateurs agricoles'), Icons.calculate, _openCalculator),
        _tileCard(t('Agricultural assistant', 'Assistant agricole'), Icons.smart_toy, () => setState(() => selected = 3)),
      ],
    );
  }

  Widget _tileCard(String title, IconData icon, VoidCallback onTap) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: green, size: 30),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }

  Widget farm() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(t('Farm Management', 'Gestion agricole'), style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        FilledButton.icon(
          onPressed: addActivity,
          icon: const Icon(Icons.add),
          label: Text(t('Record farm activity', 'Enregistrer une activité')),
        ),
        const SizedBox(height: 15),
        Text(t('Activity records', 'Registre des activités'), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 19)),
        if (activities.isEmpty)
          Card(child: ListTile(title: Text(t('No activities recorded yet.', 'Aucune activité enregistrée.')))),
        ...activities.reversed.map(
          (activity) => Card(
            child: ListTile(
              title: Text(activity),
              leading: const Icon(Icons.check_circle, color: green),
              trailing: IconButton(
                icon: const Icon(Icons.delete),
                onPressed: () => setState(() => activities.remove(activity)),
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        FilledButton.tonal(
          onPressed: _openCalculator,
          child: Text(t('Open farm calculators', 'Ouvrir les calculateurs')),
        ),
      ],
    );
  }

  Future<void> addActivity() async {
    final controller = TextEditingController();
    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(t('New farm activity', 'Nouvelle activité')),
        content: TextField(
          controller: controller,
          decoration: InputDecoration(hintText: t('Enter activity details', 'Détails de l’activité')),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(t('Cancel', 'Annuler'))),
          FilledButton(onPressed: () => Navigator.pop(context, controller.text.trim()), child: Text(t('Save', 'Enregistrer'))),
        ],
      ),
    );
    if (result != null && result.isNotEmpty) {
      setState(() => activities.add(result));
    }
    controller.dispose();
  }

  Widget academy() {
    final items = [
      ('crop', t('Crop production', 'Production végétale'), Icons.grass),
      ('fish', t('Catfish farming', 'Élevage de silures'), Icons.set_meal),
      ('poultry', t('Broiler & poultry management', 'Gestion avicole'), Icons.egg_alt),
      ('livestock', t('Livestock & animal health', 'Élevage et santé animale'), Icons.pets),
    ];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(t('Agricultural Academy', 'Académie agricole'), style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 15),
        ...items.map(
          (item) => Card(
            child: ListTile(
              leading: Icon(item.$3, color: green, size: 28),
              title: Text(item.$2, style: const TextStyle(fontWeight: FontWeight.w600)),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _openGuide(item.$1),
            ),
          ),
        ),
      ],
    );
  }

  Widget profile() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(radius: 45, child: Icon(Icons.person, size: 50)),
            const SizedBox(height: 15),
            Text(widget.isPro ? 'Make Farming Easy PRO' : 'Make Farming Easy', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text(t('Your agricultural companion', 'Votre compagnon agricole')),
            const SizedBox(height: 10),
            Text(kBackendUrl.isEmpty ? t('AI Mode: Offline fallback', 'IA : Hors-ligne') : t('AI Mode: Live backend', 'IA : Connecté')),
            const SizedBox(height: 18),
            FilledButton.icon(
              onPressed: _openPro,
              icon: const Icon(Icons.workspace_premium),
              label: Text(widget.isPro ? t('VIP Pro Active', 'VIP Pro Actif') : t('Upgrade to Pro (VIP)', 'Passer à Pro (VIP)')),
            ),
          ],
        ),
      ),
    );
  }
}

class GuideDetailPage extends StatelessWidget {
  final String guideKey;
  final bool french;
  final bool isPro;
  final VoidCallback onRequestPro;

  const GuideDetailPage({
    super.key,
    required this.guideKey,
    required this.french,
    required this.isPro,
    required this.onRequestPro,
  });

  String t(String en, String fr) => french ? fr : en;

  @override
  Widget build
