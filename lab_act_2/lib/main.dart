import 'package:flutter/material.dart';

void main() {
  runApp(const MyProfile());
}

class MyProfile extends StatelessWidget {
  const MyProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Let\'s Get to Know Me',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2D4A1E)),
        brightness: Brightness.light,
      ),
      home: const ProfilePage(),
    );
  }
}

// First Page 
class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
 final PageController _pageController = PageController();

 void _goToPage(int index) {   
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  // StartScreen --> ProfileScreen --> FunFactsScreen
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          StartScreen(onStart: () => _goToPage(1)),
          ProfileScreen(
            onBack: () => _goToPage(0),
            onMoreFunFacts: () => _goToPage(2),
          ),
          FunFactsScreen(onBackToProfile: () => _goToPage(1)),
        ],
      ),
    );
  }
}



// First Page UI Edit
class StartScreen extends StatelessWidget {
  final VoidCallback onStart;
  const StartScreen({super.key, required this.onStart});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFFF7F5F0),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Opacity(
            opacity: 1.0,
            child: Image.asset(
              'assets/background-photo.png', 
              fit: BoxFit.cover,
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(28),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 22,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF23331A),
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black38,
                          offset: Offset(4, 6),
                          blurRadius: 0, 
                        ),
                      ],
                    ),
                    child: const Text(
                      "Let's Get to Know\nEach Other!",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.w800,
                        height: 1.2,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 36),
                  ElevatedButton(
                    onPressed: onStart,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2D4A1E),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text(
                      'Click to Start',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Second Page UI Edit
class ProfileScreen extends StatelessWidget {
  final VoidCallback onBack;
  final VoidCallback onMoreFunFacts;

  const ProfileScreen({
    super.key,
    required this.onBack,
    required this.onMoreFunFacts,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF8F5),
      appBar: AppBar(
        title: const Text('About Lorin'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: onBack,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.bottomCenter,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Image.asset(
                    'assets/cover-photo.jpg',
                    width: double.infinity,
                    height: 150,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  bottom: -44,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xFFFAF8F5),
                    ),
                    child: const CircleAvatar(
                      radius: 46,
                      backgroundImage: AssetImage('assets/profile-picture.png'),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 54),

            SizedBox(
              width: double.infinity,
              child: Card(
                elevation: 0,
                color: const Color(0xFFEBF1E6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Name: Samantha Lorin G. Hidalgo',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        'Birthdate: August 2, 2006',
                        style: TextStyle(fontSize: 15),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Cards: Interests, Hobbies, Skills, Personal Goals
            const SizedBox(height: 18),
            const _SectionCard(
              title: 'Interest and Hobbies',
              items: [
                'Animated Movies and Series (or any movies with heavy CGI)',
                'Cafes',
                'Reading mangas, manhwas & manhuas',
                'Getting my nails done',
              ],
            ),
            const SizedBox(height: 14),
            const _SectionCard(
              title: 'Skills',
              items: [
                'Basic hand sewing skills',
                'Crocheting (used to be my hobby in high school but stopped during SHS)',
                'Moderate Sudoku Player',
              ],
            ),
            const SizedBox(height: 14),
            const _SectionCard(
              title: 'Personal Goals',
              items: [
                'I want to get back to my old hobbies that I stopped because life suddenly got busier.',
                'Learn more about what I actually like instead of just following what the majority asked me to do or to be.',
                'Spend more time with myself. Been neglecting and not listening to her.',
              ],
            ),
            const SizedBox(height: 24),
            Center(
              child: FilledButton.tonal(
                onPressed: onMoreFunFacts,
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 14,
                  ),
                ),
                child: const Text(
                  'Click for more fun facts!',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Card Widgets
class _SectionCard extends StatelessWidget {
  final String title;
  final List<String> items;

  const _SectionCard({required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.grey.shade300),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: Color(0xFF2D4A1E),
              ),
            ),
            const SizedBox(height: 10),
            ...items.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('•  ', style: TextStyle(fontWeight: FontWeight.bold)),
                    Expanded(child: Text(item, style: const TextStyle(height: 1.35))),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Fun Facts Page 
class FunFactsScreen extends StatefulWidget {
  final VoidCallback onBackToProfile;
  const FunFactsScreen({super.key, required this.onBackToProfile});

  @override
  State<FunFactsScreen> createState() => _FunFactsScreenState();
}

class _FunFactsScreenState extends State<FunFactsScreen> {
  final TextEditingController _messageController = TextEditingController();
  int _factIndex = 0;

  // Fun Facts Info:
  final List<_FunFactItem> _facts = const [
    _FunFactItem(
      question: 'Favorite Color?',
      answer: 'Green',
      note: '(can you tell by the theme of my profile? hehe.)',
      primaryColor: Color(0xFF23331A),
      accentColor: Color(0xFF5B8C3A),
    ),
    _FunFactItem(
      question: 'Favorite Movie?',
      answer: 'Shrek!',
      note: '',
      primaryColor: Color(0xFF24341C),
      accentColor: Color(0xFF588157),
    ),
    _FunFactItem(
      question: 'Cat or Dog?',
      answer: 'Both!',
      note:
          "p.s. I have 2 white cats rn. They're named Siopao 'pao-pao' and Shy",
      primaryColor: Color(0xFF263322),
      accentColor: Color(0xFF52796F),
    ),
    _FunFactItem(
      question: 'What kind of music have you been into lately?',
      answer: 'Pop Rock',
      note: '(specifically Don Toliver)',
      primaryColor: Color(0xFF1F2E24),
      accentColor: Color(0xFF3A5A40),
    ),
    _FunFactItem(
      question: 'Astrological Sign?',
      answer: 'Leo',
      note: '',
      primaryColor: Color(0xFF2B2E1A),
      accentColor: Color(0xFF6A7034),
    ),
    _FunFactItem(
      question: "What’s your dream career?",
      answer: 'Entering the Tech Industry',
      note:
          'Childhood Dream: Fashion Industry/Journalism\nCurrent: Any tech related (basta walang code ;p)',
      primaryColor: Color(0xFF1E2D24),
      accentColor: Color(0xFF476B52),
    ),
  ];

  // Button Functions 
  void _prevFact() {
    setState(() {
      _factIndex = (_factIndex - 1 + _facts.length) % _facts.length;
    });
  }

  void _nextFact() {
    setState(() {
      _factIndex = (_factIndex + 1) % _facts.length;
    });
  }

  void _sendMessage() {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Sent: "$text"')));
    _messageController.clear();
  }

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  // Fun Facts Page UI Edit
  @override
  Widget build(BuildContext context) {
    final currentFact = _facts[_factIndex];

    return Scaffold(
      backgroundColor: currentFact.primaryColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: widget.onBackToProfile,
        ),
        title: const Text('More Facts!'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: 250,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: LinearGradient(
                      colors: [
                        currentFact.accentColor,
                        currentFact.primaryColor,
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        currentFact.answer,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 30,
                          fontWeight: FontWeight.w800,
                          height: 1.15,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        currentFact.note,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: -28,
                  right: -16,
                  child: Transform.rotate(
                    angle: 0.14, 
                    child: Image.asset(
                      'assets/id-card.png', 
                      height: 105,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 36),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton.filledTonal(
                  onPressed: _prevFact,
                  icon: const Icon(Icons.chevron_left),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Text(
                      currentFact.question,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                IconButton.filledTonal(
                  onPressed: _nextFact,
                  icon: const Icon(Icons.chevron_right),
                ),
              ],
            ),
            const SizedBox(height: 28),

            // Message Box Edit:
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFFAF8F5),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Curious about something? Ask here!',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1E2B17),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _messageController,
                    maxLines: 2,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: _sendMessage,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2D4A1E),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('Send Message'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Fun Facts Items
class _FunFactItem {
  final String question;
  final String answer;
  final String note;
  final Color primaryColor;
  final Color accentColor;

  const _FunFactItem({
    required this.question,
    required this.answer,
    required this.note,
    required this.primaryColor,
    required this.accentColor,
  });
}
