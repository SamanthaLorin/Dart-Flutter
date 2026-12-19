import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const OHEventRegistration());
}

class OHEventRegistration extends StatelessWidget {
  const OHEventRegistration({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFEBE5DD),
      ),
      home: const WelcomePage(),
    );
  }
}

// Welcome Page UI Edit 
class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'OURAN HIGHSCHOOL',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  Image.asset('assets/OuranLogo.png', width: 60, height: 60),
                ],
              ),
              const SizedBox(height: 10),
              const Text(
                'CAMPUS\nEVENT\nREGISTRATION',
                style: TextStyle(fontSize: 40, fontWeight: FontWeight.w900, height: 1.0),
              ),
              const Divider(color: Colors.black, thickness: 2, height: 24),
              const Text(
                'EDUCATION IS OUR BUSINESS',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
              const Spacer(),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(28),
                  boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 10)],
                ),
                child: Column(
                  children: [
                    const Text('Welcome!', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    const Text(
                      'This is the campus event registration. You are not required to login. Simply register for upcoming events of Ouran Highschool.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.black54),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFEB8A22),
                        foregroundColor: Colors.white,
                        minimumSize: const Size(double.infinity, 48),
                      ),
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => const EventsDetails()),
                        );
                      },
                      child: const Text('Get Started', style: TextStyle(fontSize: 18)),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              const Text(
                'Welcome to Ouran Highschool Campus Event Registration!',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class EventsDetails extends StatefulWidget {
  const EventsDetails({super.key});

  @override
  State<EventsDetails> createState() => _EventsDetailsState();
}

class _EventsDetailsState extends State<EventsDetails> {
  int currentIndex = 0;
  String selectedFilter = 'All';

  // Event Infos 
  final List<Map<String, String>> events = [
    {
      'title': 'A.Y. 2027-2028 Orientation Program',
      'category': 'Orientation',
      'image': 'assets/Orientation-image.png',
      'short': 'Ready to start a new academic year? Grab your friends and have a joyful beginning for this year!',
      'date': 'August xx, 2027',
      'time': '1:00PM-4:00PM',
      'place': 'Events Hall, Main Building, 1st Floor',
      'audience': 'Open to all students',
      'desc': 'Come join us on August xx, 2027, 1:00PM-4:00PM in Ouran Highschool Events Hall. This event is open to all students!',
    },
    {
      'title': 'Campus Foundation Week - Night Fair',
      'category': 'Foundation Week',
      'image': 'assets/NightFair.png',
      'short': "The long week of fun doesn't end without a night with fireworks and delicious food from booths!",
      'date': 'November xx, 2027',
      'time': '5:30PM-10:00PM',
      'place': 'Side of Main Bulding, Open Grounds',
      'audience': 'Open to all students',
      'desc': 'Enjoy fireworks, food booths, games, and performances for Campus Foundation Week.',
    },
  ];

  Map<String, Map<String, String>> registeredUsers = {};
  String? lastRegisteredTitle;
  bool showSuccessBox = false;

  Future<void> openEvent(Map<String, String> event) async {
      final title = event['title']!;
      final saved = registeredUsers[title];

      final result = await Navigator.push<Map<String, String>>(
        context,
        MaterialPageRoute(
          builder: (context) => EventDetailPage(event: event, existingData: saved),
        ),
      );

      if (result != null) {
        setState(() {
          registeredUsers[title] = result;
          lastRegisteredTitle = title;
          showSuccessBox = true;
          currentIndex = 1;
        });
      }
    }

  @override
  Widget build(BuildContext context) {
    final filteredEvents = selectedFilter == 'All'
        ? events
        : events.where((e) => e['category'] == selectedFilter).toList();

    return Scaffold(
      body: SafeArea(
        child: currentIndex == 0
            ? HomePage(
                events: filteredEvents,
                selectedFilter: selectedFilter,
                onFilterChanged: (value) => setState(() => selectedFilter = value),
                onEventTap: openEvent,
              )
            : MyEventsPage(
                events: events,
                registeredUsers: registeredUsers,
                lastRegisteredTitle: lastRegisteredTitle,
                showSuccessBox: showSuccessBox,
                onCancel: (title) {
                  setState(() {
                    registeredUsers.remove(title);
                    if (lastRegisteredTitle == title) {
                      showSuccessBox = false;
                    }
                  });
                },
                onModify: (event) => openEvent(event),
              ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        selectedItemColor: const Color(0xFFEB8A22),
        onTap: (index) => setState(() => currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_month), label: 'My Events'),
        ],
      ),
    );
  }
}

// ---------------- HOMEPAGE ----------------
  class HomePage extends StatelessWidget {
  final List<Map<String, String>> events;
  final String selectedFilter;
  final Function(String) onFilterChanged;
  final Function(Map<String, String>) onEventTap;

  const HomePage({
    super.key,
    required this.events,
    required this.selectedFilter,
    required this.onFilterChanged,
    required this.onEventTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('OURAN HIGHSCHOOL', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            Image.asset('assets/OuranLogo.png', width: 60, height: 60),
          ],
        ),
        const SizedBox(height: 16),
        const Center(
          child: Text(
            'OURAN HIGHSCHOOL',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: Color(0xFFEB8A22)),
          ),
        ),
        const Center(
          child: Text('CAMPUS EVENTS', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900)),
        ),
        const SizedBox(height: 16),
        Align(
          alignment: Alignment.centerLeft,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: const Color(0xFFEB8A22),
              borderRadius: BorderRadius.circular(20),
            ),
            child: DropdownButton<String>(
              value: selectedFilter,
              dropdownColor: const Color(0xFFEB8A22),
              underline: const SizedBox(),
              iconEnabledColor: Colors.white,
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              items: const [
                DropdownMenuItem(value: 'All', child: Text('All')),
                DropdownMenuItem(value: 'Orientation', child: Text('Orientation')),
                DropdownMenuItem(value: 'Foundation Week', child: Text('Foundation Week')),
              ],
              onChanged: (val) {
                if (val != null) onFilterChanged(val);
              },
            ),
          ),
        ),
        const SizedBox(height: 16),
        for (var event in events)
          Card(
            color: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
            margin: const EdgeInsets.only(bottom: 16),
            child: InkWell(
              borderRadius: BorderRadius.circular(24),
              onTap: () => onEventTap(event),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: Image.asset(event['image']!, width: 140, height: 155, fit: BoxFit.cover),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(event['title']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                          const SizedBox(height: 6),
                          Text(event['short']!, maxLines: 4, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12, color: Colors.black54)),
                          const SizedBox(height: 8),
                          const Text('Click here to Register.', style: TextStyle(color: Color(0xFFEB8A22), fontSize: 12)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

// ---------------- EventRegistrationPage ----------------

class EventDetailPage extends StatefulWidget {
  final Map<String, String> event;
  final Map<String, String>? existingData;

  const EventDetailPage({super.key, required this.event, this.existingData});

  @override
  State<EventDetailPage> createState() => _EventDetailPageState();
}

class _EventDetailPageState extends State<EventDetailPage> {
  late TextEditingController nameController;
  late TextEditingController idController;
  late TextEditingController emailController;
  String gradeLevel = 'Grade 7';

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.existingData?['name'] ?? '');
    idController = TextEditingController(text: widget.existingData?['id'] ?? '');
    emailController = TextEditingController(text: widget.existingData?['email'] ?? '');
    gradeLevel = widget.existingData?['grade'] ?? 'Grade 7';
  }

  @override
  Widget build(BuildContext context) {
    final e = widget.event;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        title: const Text('Event Details'),
      ),
      body: ListView(
        children: [
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(e['image']!, width: 145, height: 160, fit: BoxFit.cover),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(e['title']!, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      Text('DATE: ${e['date']}'),
                      Text('TIME: ${e['time']}'),
                      Text('PLACE: ${e['place']}'),
                      Text('WHO: ${e['audience']}'),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Event Description:', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(e['desc']!, style: const TextStyle(color: Colors.black54)),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: Column(
                    children: [
                      const Text('Event Registration', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 14),
                      TextField(
                        controller: nameController,
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Icons.person),
                          hintText: 'Full Name',
                          filled: true,
                          fillColor: Color(0xFFE6E3DF),
                          border: OutlineInputBorder(borderSide: BorderSide.none, borderRadius: BorderRadius.all(Radius.circular(24))),
                        ),
                      ),
                      const SizedBox(height: 10),
                      DropdownButtonFormField<String>(
                        initialValue: gradeLevel,
                        decoration: const InputDecoration(
                          filled: true,
                          fillColor: Color(0xFFE6E3DF),
                          border: OutlineInputBorder(borderSide: BorderSide.none, borderRadius: BorderRadius.all(Radius.circular(24))),
                        ),
                        items: const [
                          DropdownMenuItem(value: 'Grade 7', child: Text('Grade 7')),
                          DropdownMenuItem(value: 'Grade 8', child: Text('Grade 8')),
                          DropdownMenuItem(value: 'Grade 9', child: Text('Grade 9')),
                          DropdownMenuItem(value: 'Grade 10', child: Text('Grade 10')),
                          DropdownMenuItem(value: 'Grade 11', child: Text('Grade 11')),
                          DropdownMenuItem(value: 'Grade 12', child: Text('Grade 12')),
                        ],
                        onChanged: (val) {
                          if (val != null) setState(() => gradeLevel = val);
                        },
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: idController,
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Icons.badge),
                          hintText: 'Student ID Number',
                          filled: true,
                          fillColor: Color(0xFFE6E3DF),
                          border: OutlineInputBorder(borderSide: BorderSide.none, borderRadius: BorderRadius.all(Radius.circular(24))),
                        ),
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: emailController,
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Icons.email),
                          hintText: 'School Email',
                          filled: true,
                          fillColor: Color(0xFFE6E3DF),
                          border: OutlineInputBorder(borderSide: BorderSide.none, borderRadius: BorderRadius.all(Radius.circular(24))),
                        ),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFEB8A22),
                          foregroundColor: Colors.white,
                          minimumSize: const Size(double.infinity, 46),
                        ),
                        onPressed: () {
                          if (nameController.text.trim().isEmpty || idController.text.trim().isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Fill in Name and Student ID.')),
                            );
                            return;
                          }
                          Navigator.pop(context, {
                            'name': nameController.text.trim(),
                            'grade': gradeLevel,
                            'id': idController.text.trim(),
                            'email': emailController.text.trim(),
                          });
                        },
                        child: const Text('Register', style: TextStyle(fontSize: 18)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------- MyEventsPage ----------------
class MyEventsPage extends StatelessWidget {
  final List<Map<String, String>> events;
  final Map<String, Map<String, String>> registeredUsers;
  final String? lastRegisteredTitle;
  final bool showSuccessBox;
  final Function(String) onCancel;
  final Function(Map<String, String>) onModify;

  const MyEventsPage({
    super.key,
    required this.events,
    required this.registeredUsers,
    required this.lastRegisteredTitle,
    required this.showSuccessBox,
    required this.onCancel,
    required this.onModify,
  });

  @override
  Widget build(BuildContext context) {
    final lastEvent = events.where((e) => e['title'] == lastRegisteredTitle).firstOrNull;
    final lastUser = lastRegisteredTitle != null ? registeredUsers[lastRegisteredTitle] : null;

    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        if (showSuccessBox && lastEvent != null && lastUser != null) ...[
          const CircleAvatar(
            radius: 46,
            backgroundColor: Color(0xFFD47412),
            child: Icon(Icons.check, color: Colors.white, size: 54),
          ),
          const SizedBox(height: 12),
          const Text(
            'Event Registration\nSuccessful!',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24)),
            child: Column(
              children: [
                Text(lastEvent['title']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
                const SizedBox(height: 6),
                Text(lastEvent['short']!, textAlign: TextAlign.center, style: const TextStyle(color: Colors.black54)),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(18)),
                  child: Row(
                    children: [
                      const Icon(Icons.person, size: 30),
                      const SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(lastUser['name']!, style: const TextStyle(fontWeight: FontWeight.bold)),
                          Text('ID: ${lastUser['id']} • ${lastUser['grade']}'),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => onCancel(lastEvent['title']!),
                  child: const Text('Cancel'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFEB8A22), foregroundColor: Colors.white),
                  onPressed: () => onModify(lastEvent),
                  child: const Text('Modify Registration'),
                ),
              ),
            ],
          ),
          const Divider(height: 28, thickness: 2),
        ],
        const Text('My Registrations', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        if (registeredUsers.isEmpty)
          const Text('No registrations yet.')
        else
          for (var event in events.where((e) => registeredUsers.containsKey(e['title'])))
            Card(
              color: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
              margin: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: Image.asset(event['image']!, width: 120, height: 110, fit: BoxFit.cover),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(event['title']!, style: const TextStyle(fontWeight: FontWeight.bold)),
                          Text("${event['date']} - ${event['time']}", style: const TextStyle(fontSize: 12)),
                          const SizedBox(height: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                            decoration: BoxDecoration(color: Colors.green.shade700, borderRadius: BorderRadius.circular(12)),
                            child: const Text('Registered', style: TextStyle(color: Colors.white, fontSize: 12)),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
      ],
    );
  }
}