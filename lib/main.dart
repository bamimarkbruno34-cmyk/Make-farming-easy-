
import 'package:flutter/material.dart';

void main() => runApp(const MakeFarmingEasy());

const green = Color(0xFF176B3A);

class MakeFarmingEasy extends StatelessWidget {
  const MakeFarmingEasy({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Make Farming Easy',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: green),
        useMaterial3: true,
      ),
      home: const MainPage(),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int selected = 0;
  final activities = <String>[];

  final pages = [
    'Home',
    'Farm Management',
    'Agricultural Academy',
    'Farm Assistant',
    'Profile',
  ];

  @override
  Widget build(BuildContext context) {
    final screens = [
      home(),
      farm(),
      academy(),
      assistant(),
      profile(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'MAKE FARMING EASY',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: green,
        foregroundColor: Colors.white,
      ),
      body: screens[selected],
      bottomNavigationBar: NavigationBar(
        selectedIndex: selected,
        onDestinationSelected: (value) {
          setState(() => selected = value);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(
            icon: Icon(Icons.agriculture), label: 'Farm'),
          NavigationDestination(
            icon: Icon(Icons.menu_book), label: 'Learn'),
          NavigationDestination(
            icon: Icon(Icons.smart_toy), label: 'Assistant'),
          NavigationDestination(
            icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  Widget home() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: green,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Grow smarter. Farm better.',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 10),
              Text(
                'Your agricultural companion for better production.',
                style: TextStyle(color: Colors.white),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const Text('Explore agriculture',
            style: TextStyle(fontSize: 21,
                fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        feature('Crop farming', Icons.grass, 2),
        feature('Fish farming', Icons.set_meal, 1),
        feature('Poultry farming', Icons.egg_alt, 2),
        feature('Livestock farming', Icons.pets, 2),
        feature('Farm calculators', Icons.calculate, 1),
        feature('Agricultural assistant', Icons.smart_toy, 3),
      ],
    );
  }

  Widget feature(String title, IconData icon, int page) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: green, size: 30),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () => setState(() => selected = page),
      ),
    );
  }

  Widget farm() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Farm Management',
            style: TextStyle(fontSize: 24,
                fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        FilledButton.icon(
          onPressed: addActivity,
          icon: const Icon(Icons.add),
          label: const Text('Record farm activity'),
        ),
        const SizedBox(height: 15),
        const Text('Activity records',
            style: TextStyle(fontWeight: FontWeight.bold,
                fontSize: 19)),
        if (activities.isEmpty)
          const Card(
            child: ListTile(
              title: Text('No activities recorded yet.'),
            ),
          ),
        ...activities.reversed.map((activity) => Card(
          child: ListTile(
            title: Text(activity),
            leading: const Icon(Icons.check_circle, color: green),
            trailing: IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () {
                setState(() => activities.remove(activity));
              },
            ),
          ),
        )),
        const SizedBox(height: 20),
        FilledButton.tonal(
          onPressed: openCalculator,
          child: const Text('Open farm calculators'),
        ),
      ],
    );
  }

  Future<void> addActivity() async {
    final controller = TextEditingController();
    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('New farm activity'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            hintText: 'Enter activity details',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () =>
                Navigator.pop(context, controller.text.trim()),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    if (result != null && result.isNotEmpty) {
      setState(() => activities.add(result));
    }
    controller.dispose();
  }

  void openCalculator() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const CalculatorPage(),
      ),
    );
  }

  Widget academy() {
    final lessons = {
      'Catfish farming':
          'Use healthy fingerlings, monitor water quality, feed appropriately and separate fish by size to reduce cannibalism.',
      'Broiler management':
          'Prepare a clean brooding area, provide suitable warmth, clean water and starter feed. Observe chick behaviour.',
      'Crop production':
          'Choose suitable varieties, prepare the soil, respect planting distances and monitor pests and diseases.',
      'Vaccination':
          'Follow the vaccine label, correct storage conditions, dosage and veterinary vaccination programme.',
      'Animal health':
          'Observe animals daily. Watch for appetite loss, unusual behaviour, diarrhoea and breathing difficulties.',
    };

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Agricultural Academy',
            style: TextStyle(fontSize: 24,
                fontWeight: FontWeight.bold)),
        const SizedBox(height: 15),
        ...lessons.entries.map((lesson) => Card(
          child: ExpansionTile(
            leading: const Icon(Icons.school, color: green),
            title: Text(lesson.key),
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(lesson.value),
              ),
            ],
          ),
        )),
      ],
    );
  }

  Widget assistant() {
    return const AssistantPage();
  }

  Widget profile() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 45,
            child: Icon(Icons.person, size: 50),
          ),
          SizedBox(height: 15),
          Text('Make Farming Easy',
              style: TextStyle(fontSize: 22,
                  fontWeight: FontWeight.bold)),
          Text('Your agricultural companion'),
          SizedBox(height: 10),
          Text('Version 1.0'),
        ],
      ),
    );
  }
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final area = TextEditingController(text: '10');
  final density = TextEditingController(text: '10');
  final feed = TextEditingController(text: '5');
  final gain = TextEditingController(text: '10');

  double get number => double.tryParse(area.text) ?? 0;
  double get fish => number *
      (double.tryParse(density.text) ?? 0);
  double get fcr {
    final weight = double.tryParse(gain.text) ?? 0;
    return weight > 0
        ? (double.tryParse(feed.text) ?? 0) / weight
        : 0;
  }

  @override
  void dispose() {
    area.dispose();
    density.dispose();
    feed.dispose();
    gain.dispose();
    super.dispose();
  }

  Widget field(TextEditingController c, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: c,
        keyboardType: const TextInputType.numberWithOptions(
            decimal: true),
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        onChanged: (_) => setState(() {}),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Farm Calculators')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Stocking density',
              style: TextStyle(fontSize: 20,
                  fontWeight: FontWeight.bold)),
          field(area, 'Tank area (square metres)'),
          field(density, 'Fish per square metre'),
          Card(
            child: ListTile(
              title: const Text('Estimated fish'),
              trailing: Text(fish.toStringAsFixed(0)),
            ),
          ),
          const Divider(height: 35),
          const Text('Feed conversion ratio',
              style: TextStyle(fontSize: 20,
                  fontWeight: FontWeight.bold)),
          field(feed, 'Feed consumed (kg)'),
          field(gain, 'Weight gained (kg)'),
          Card(
            child: ListTile(
              title: const Text('FCR'),
              trailing: Text(fcr.toStringAsFixed(2)),
            ),
          ),
        ],
      ),
    );
  }
}

class AssistantPage extends StatefulWidget {
  const AssistantPage({super.key});

  @override
  State<AssistantPage> createState() => _AssistantPageState();
}

class _AssistantPageState extends State<AssistantPage> {
  final question = TextEditingController();
  String answer = '';

  void ask() {
    final q = question.text.toLowerCase();
    String result;

    if (q.contains('fish') || q.contains('catfish')) {
      result = 'Monitor water quality, stocking density, feeding, '
          'fish behaviour and mortality. Grade fish by size when '
          'necessary to reduce cannibalism.';
    } else if (q.contains('chick') || q.contains('broiler')) {
      result = 'Prepare a clean brooder, provide suitable warmth, '
          'fresh water and starter feed. Follow a locally approved '
          'vaccination programme.';
    } else if (q.contains('crop') || q.contains('plant')) {
      result = 'Identify the crop and growth stage. Monitor soil '
          'moisture, weeds, pests and disease symptoms.';
    } else {
      result = 'Please specify whether your question concerns crops, '
          'fish, poultry or livestock. Include the age, symptoms '
          'and your production goal.';
    }

    setState(() => answer = result);
  }

  @override
  void dispose() {
    question.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Agricultural Assistant',
            style: TextStyle(fontSize: 24,
                fontWeight: FontWeight.bold)),
        const SizedBox(height: 15),
        TextField(
          controller: question,
          minLines: 3,
          maxLines: 5,
          decoration: const InputDecoration(
            hintText: 'Ask your farming question...',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 12),
        FilledButton.icon(
          onPressed: () {
            if (question.text.trim().isNotEmpty) ask();
          },
          icon: const Icon(Icons.send),
          label: const Text('Get guidance'),
        ),
        if (answer.isNotEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(answer),
            ),
          ),
        const Text(
          'This is an offline educational assistant, not a live AI '
          'service or professional disease diagnosis.',
        ),
      ],
    );
  }
}
