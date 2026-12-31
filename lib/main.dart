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
  Widget build(BuildContext context) {
    final sections = GuidesData.forCategory(guideKey);
    final title = switch (guideKey) {
      'crop' => t('Crop Production Manual', 'Manuel des Cultures'),
      'fish' => t('Fish Farming Manual', 'Manuel de Pisciculture'),
      'poultry' => t('Poultry Farming Manual', 'Manuel d’Aviculture'),
      _ => t('Livestock Manual', 'Manuel d’Élevage'),
    };

    return Scaffold(
      appBar: AppBar(title: Text(title), backgroundColor: green, foregroundColor: Colors.white),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: sections.length,
        itemBuilder: (context, i) {
          final s = sections[i];
          final locked = s.isPro && !isPro;
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: locked
                ? ListTile(
                    leading: const Icon(Icons.lock, color: Colors.amber),
                    title: Text(t(s.titleEn, s.titleFr), style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(t('PRO VIP — tap to unlock', 'PRO VIP — appuyez pour débloquer')),
                    trailing: const Chip(label: Text('PRO', style: TextStyle(fontSize: 10)), backgroundColor: Colors.amber),
                    onTap: onRequestPro,
                  )
                : ExpansionTile(
                    initiallyExpanded: i == 0,
                    leading: Icon(s.icon, color: green),
                    title: Text(t(s.titleEn, s.titleFr), style: const TextStyle(fontWeight: FontWeight.bold)),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Align(alignment: Alignment.centerLeft, child: Text(t(s.bodyEn, s.bodyFr))),
                      ),
                    ],
                  ),
          );
        },
      ),
    );
  }
}

class ProUpgradePage extends StatelessWidget {
  final bool french;
  final bool isPro;
  final VoidCallback onActivatePro;

  const ProUpgradePage({
    super.key,
    required this.french,
    required this.isPro,
    required this.onActivatePro,
  });

  String t(String en, String fr) => french ? fr : en;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Make Farming Easy PRO'), backgroundColor: green, foregroundColor: Colors.white),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: green, borderRadius: BorderRadius.circular(18)),
            child: Column(
              children: [
                const Icon(Icons.workspace_premium, color: Colors.amber, size: 48),
                const SizedBox(height: 8),
                Text(t('Unlock VIP Commercial Guides', 'Débloquer les Guides VIP'), style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(t('2,500 FCFA / month • 20,000 FCFA / year', '2 500 FCFA / mois • 20 000 FCFA / an'), style: const TextStyle(color: Colors.amber)),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text(t('Supports MTN Mobile Money & Orange Money verification via your backend before public launch.', 'Prend en charge MTN MoMo et Orange Money via votre backend avant publication.')),
          const SizedBox(height: 20),
          if (!isPro)
            FilledButton.icon(
              onPressed: onActivatePro,
              icon: const Icon(Icons.lock_open),
              label: Text(t('Activate PRO Preview', 'Activer Aperçu PRO')),
            )
          else
            Center(child: Text(t('✓ VIP Pro Active', '✓ VIP Pro Actif'), style: const TextStyle(color: green, fontWeight: FontWeight.bold))),
        ],
      ),
    );
  }
}

class CalculatorPage extends StatefulWidget {
  final bool french;
  const CalculatorPage({super.key, required this.french});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final area = TextEditingController(text: '10');
  final density = TextEditingController(text: '10');
  final feed = TextEditingController(text: '5');
  final gain = TextEditingController(text: '10');
  final bagPrice = TextEditingController(text: '17000');

  String t(String en, String fr) => widget.french ? fr : en;

  double get fish => (double.tryParse(area.text) ?? 0) * (double.tryParse(density.text) ?? 0);
  double get fcr {
    final w = double.tryParse(gain.text) ?? 0;
    return w > 0 ? (double.tryParse(feed.text) ?? 0) / w : 0;
  }

  double get feedBudgetFcfa {
    final bags = (double.tryParse(feed.text) ?? 0) / 15.0;
    return bags * (double.tryParse(bagPrice.text) ?? 0);
  }

  @override
  void dispose() {
    area.dispose();
    density.dispose();
    feed.dispose();
    gain.dispose();
    bagPrice.dispose();
    super.dispose();
  }

  Widget field(TextEditingController c, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: c,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
        onChanged: (_) => setState(() {}),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(t('Farm Calculators', 'Calculateurs agricoles')), backgroundColor: green, foregroundColor: Colors.white),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          field(area, t('Pond / tank area (m²)', 'Surface bassin / bac (m²)')),
          field(density, t('Stocking density (fish/m²)', 'Densité (poissons/m²)')),
          field(feed, t('Feed used (kg)', 'Aliment utilisé (kg)')),
          field(gain, t('Weight gain (kg)', 'Gain de poids (kg)')),
          field(bagPrice, t('15 kg bag price (FCFA)', 'Prix sac 15 kg (FCFA)')),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${t('Estimated stock', 'Effectif estimé')}: ${fish.toStringAsFixed(0)}'),
                  Text('${t('FCR', 'ICA')}: ${fcr.toStringAsFixed(2)}'),
                  Text('${t('Feed budget', 'Budget aliment')}: ${feedBudgetFcfa.toStringAsFixed(0)} FCFA'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class AssistantPage extends StatefulWidget {
  final bool french;
  final bool isPro;

  const AssistantPage({super.key, required this.french, required this.isPro});

  @override
  State<AssistantPage> createState() => _AssistantPageState();
}

class _AssistantPageState extends State<AssistantPage> {
  final controller = TextEditingController();
  final messages = <(bool isUser, String text)>[];
  bool sending = false;

  String t(String en, String fr) => widget.french ? fr : en;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final prompt = controller.text.trim();
    if (prompt.isEmpty || sending) return;
    setState(() {
      messages.add((true, prompt));
      controller.clear();
      sending = true;
    });

    String reply;
    if (kBackendUrl.isEmpty) {
      reply = t(
        'Offline mode: Check water quality, feed FCR, and ventilation for your batch.',
        'Mode hors-ligne : vérifiez la qualité de l’eau, le RCA et l’aération.',
      );
    } else {
      try {
        final res = await http.post(
          Uri.parse('$kBackendUrl/chat'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({'message': prompt, 'lang': widget.french ? 'fr' : 'en'}),
        );
        if (res.statusCode == 200) {
          final data = jsonDecode(res.body) as Map<String, dynamic>;
          reply = (data['reply'] ?? '').toString().trim();
          if (reply.isEmpty) reply = t('No response received.', 'Aucune réponse reçue.');
        } else {
          reply = t('Server error (${res.statusCode}).', 'Erreur serveur (${res.statusCode}).');
        }
      } catch (_) {
        reply = t('Network error. Try again.', 'Erreur réseau. Réessayez.');
      }
    }

    if (!mounted) return;
    setState(() {
      messages.add((false, reply));
      sending = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: messages.length,
            itemBuilder: (_, i) {
              final (isUser, text) = messages[i];
              return Align(
                alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
                child: Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: isUser ? green : Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(text, style: TextStyle(color: isUser ? Colors.white : Colors.black87)),
                ),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  decoration: InputDecoration(
                    hintText: t('Ask a farming question...', 'Posez une question agricole...'),
                    border: const OutlineInputBorder(),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton.filled(onPressed: sending ? null : _send, icon: const Icon(Icons.send)),
            ],
          ),
        ),
      ],
    );
  }
}