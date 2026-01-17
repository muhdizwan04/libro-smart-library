import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:tutorial_coach_mark/tutorial_coach_mark.dart';

class TutorialKeys {
  static final mainSidebar = GlobalKey();
  static final homeSearch = GlobalKey();
  static final homeCategory = GlobalKey();
  static final homeBookItem = GlobalKey();
  static final mainBottomNav = GlobalKey();
  
  static final historyItem = GlobalKey();
  static final settingsAppearance = GlobalKey();
  static final bookDetailActions = GlobalKey();
  static final profileEdit = GlobalKey();
  static final planCards = GlobalKey();
  static final branchPicker = GlobalKey();
  static final drawerBranch = GlobalKey();
  static final drawerProfile = GlobalKey();
  static final drawerMembership = GlobalKey();
  static final journalAdd = GlobalKey();
  static final goalSlider = GlobalKey();
  static final donateButton = GlobalKey();
  static final helpTabs = GlobalKey();
}

class LibroTutorials {
  static Widget content(BuildContext context, String title, String desc, TutorialCoachMarkController controller) {
    return Container(
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF1F1F1F),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.5), blurRadius: 30, spreadRadius: 10)],
        border: Border.all(color: Colors.white12, width: 1.5),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(color: Colors.amber.withOpacity(0.1), shape: BoxShape.circle),
                child: const Icon(Icons.tips_and_updates_rounded, color: Colors.amber, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(child: Text(title, style: const TextStyle(fontWeight: FontWeight.w900, color: Colors.white, fontSize: 18, letterSpacing: -0.5))),
            ],
          ),
          const SizedBox(height: 12),
          Text(desc, style: const TextStyle(color: Colors.white, fontSize: 13, height: 1.5, fontWeight: FontWeight.w400)),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).primaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                elevation: 0,
              ),
              onPressed: () => controller.next(),
              child: const Text("Got it!", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
            ),
          ),
        ],
      ),
    );
  }

  static void show(BuildContext context, List<TargetFocus> targets, {required Function(String key) onComplete, required String key}) {
    Future.delayed(const Duration(milliseconds: 400), () {
      if (!context.mounted) return;
      TutorialCoachMark(
        targets: targets,
        colorShadow: Colors.black,
        opacityShadow: 0.8,
        textSkip: "SKIP",
        paddingFocus: 10,
        textStyleSkip: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 14, decoration: TextDecoration.underline),
        alignSkip: Alignment.topLeft,
        onFinish: () => onComplete(key),
        onSkip: () {
          onComplete(key);
          return true;
        },
      ).show(context: context);
    });
  }
}

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => LibraryProvider(),
      child: const LibroApp(),
    ),
  );
}

class LibroApp extends StatelessWidget {
  const LibroApp({super.key});
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<LibraryProvider>();
    final baseColor = provider.isColorBlindMode ? Colors.orange : const Color(0xFF1E3A8A); // Deep Blue

    return MaterialApp(
      title: 'Libro Smart Library Management',
      debugShowCheckedModeBanner: false,
      themeMode: provider.themeMode,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(
          textScaler: TextScaler.linear(provider.fontSizeScale),
        ),
        child: child!,
      ),
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: baseColor,
          brightness: Brightness.light,
          primary: baseColor,
          surface: Colors.grey.shade50,
        ),
        textTheme: GoogleFonts.plusJakartaSansTextTheme(),
        cardTheme: const CardThemeData(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(20)),
          ),
          clipBehavior: Clip.antiAlias,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            textStyle: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.grey.shade100,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: baseColor, width: 2),
          ),
          contentPadding: const EdgeInsets.all(20),
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: baseColor,
          brightness: Brightness.dark,
          primary: baseColor,
          surface: const Color(0xFF121212),
        ),
        textTheme: GoogleFonts.plusJakartaSansTextTheme(ThemeData.dark().textTheme),
        cardTheme: CardThemeData(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(color: Colors.white.withOpacity(0.1), width: 1),
          ),
          clipBehavior: Clip.antiAlias,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            textStyle: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white.withOpacity(0.05),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: baseColor, width: 2),
          ),
          contentPadding: const EdgeInsets.all(20),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}

// --- DATA MODELS ---

class Review {
  final String userName;
  final double rating;
  final String comment;
  final DateTime date;
  Review({
    required this.userName,
    required this.rating,
    required this.comment,
    required this.date,
  });
}

class JournalEntry {
  String id, date, content, mood, type;
  String? bookTitle;
  JournalEntry({
    required this.id,
    required this.date,
    required this.content,
    this.mood = "📝",
    this.type = "Thought",
    this.bookTitle,
  });
}

class User {
  String name, email, phone, gender, password, profilePic, favGenre, plan, dob;
  bool isPremium;
  int donatedCount;
  List<int> wishlist;
  List<JournalEntry> journalEntries;
  int readingGoal;

  User({
    required this.name,
    required this.email,
    required this.phone,
    required this.gender,
    required this.password,
    this.profilePic = "👤",
    this.favGenre = "All",
    this.isPremium = false,
    this.plan = "Free Plan",
    this.dob = "Select Date",
    this.donatedCount = 0,
    List<int>? wishlist,
    List<JournalEntry>? journalEntries,
    this.readingGoal = 5,
  }) : wishlist = wishlist ?? [],
       journalEntries = journalEntries ?? [];
}

class Book {
  final int id;
  final String title, author, category, branch, description, imagePath, shelf;
  final bool isNew, isPremiumBook;
  int stock;
  List<Review> userReviews;

  Book({
    required this.id,
    required this.title,
    required this.author,
    required this.category,
    required this.branch,
    required this.description,
    required this.imagePath,
    required this.shelf,
    this.isNew = false,
    this.isPremiumBook = false,
    required this.stock,
    List<Review>? userReviews,
  }) : userReviews = userReviews ?? [];

  double get avgRating => userReviews.isEmpty
      ? 0.0
      : userReviews.map((r) => r.rating).reduce((a, b) => a + b) /
            userReviews.length;
}

class Transaction {
  final int bookId;
  final DateTime borrowDate, dueDate;
  String status;
  Transaction({
    required this.bookId,
    required this.borrowDate,
    required this.dueDate,
    required this.status,
  });

  double get fine {
    DateTime now = DateTime.now();
    if (now.isBefore(dueDate)) return 0.0;
    return now.difference(dueDate).inDays * 0.50;
  }
}

// --- STATE MANAGEMENT ---

class LibraryProvider extends ChangeNotifier {
  User? currentUser;
  String selectedBranch = "Central Library 🏛️";
  String selectedCategory = "All";
  String searchQuery = "";
  bool isColorBlindMode = false;

  final List<Book> _allBooks = [
    // CENTRAL LIBRARY
    Book(
      id: 1,
      title: "The Amazing Spider Man",
      author: "Stan Lee",
      category: "Fiction",
      branch: "Central Library 🏛️",
      description: "The definitive guide to the Marvel Universe.",
      imagePath: "assets/images/the_amazing_spiderman.jpg",
      shelf: "Aisle 1-A",
      isNew: true,
      isPremiumBook: true,
      stock: 2,
    ),

    Book(
      id: 2,
      title: "Harry Potter",
      author: "J.K. Rowling",
      category: "Fiction",
      branch: "Central Library 🏛️",
      imagePath: "assets/images/Harry Potter.jpg",
      isNew: true,
      isPremiumBook: false,
      stock: 1,
      shelf: "Aisle 1-B",
      description: "The boy who lived begins his journey.",
    ),
    Book(
      id: 3,
      title: "Atomic Habits",
      author: "James Clear",
      category: "Business",
      branch: "Central Library 🏛️",
      imagePath: "assets/images/atomic_habit.png",
      isNew: false,
      isPremiumBook: false,
      stock: 5,
      shelf: "Aisle 3-A",
      description: "Small changes, remarkable results.",
    ),
    Book(
      id: 4,
      title: "Zero to One",
      author: "Peter Thiel",
      category: "Business",
      branch: "Central Library 🏛️",
      imagePath: "assets/images/Zero to One.jpg",
      isNew: true,
      isPremiumBook: true,
      stock: 3,
      shelf: "Aisle 3-B",
      description: "Notes on startups and the future.",
    ),
    Book(
      id: 5,
      title: "The History of Rome",
      author: "Mary Beard",
      category: "History",
      branch: "Central Library 🏛️",
      imagePath: "assets/images/The History of Rome.jpg",
      isNew: false,
      isPremiumBook: false,
      stock: 2,
      shelf: "Aisle 4-A",
      description: "A comprehensive look at the Roman Empire.",
    ),

    // TECH HUB
    Book(
      id: 6,
      title: "Clean Code",
      author: "Robert Martin",
      category: "Tech",
      branch: "Tech Hub 💻",
      imagePath: "assets/images/Clean Code.jpg",
      isNew: false,
      isPremiumBook: true,
      stock: 5,
      shelf: "Aisle 5-A",
      description: "A handbook of agile software craftsmanship.",
    ),
    Book(
      id: 7,
      title: "Flutter for Beginners",
      author: "Alessandro Biessek",
      category: "Tech",
      branch: "Tech Hub 💻",
      imagePath: "assets/images/flutter for beginners.jpg",
      isNew: true,
      isPremiumBook: false,
      stock: 8,
      shelf: "Aisle 5-B",
      description: "Learn to build cross-platform apps.",
    ),
    Book(
      id: 8,
      title: "AI Revolution",
      author: "Sam Altman",
      category: "Tech",
      branch: "Tech Hub 💻",
      imagePath: "assets/images/ai revolution.jpg",
      isNew: true,
      isPremiumBook: true,
      stock: 2,
      shelf: "Aisle 5-C",
      description: "The future of Artificial Intelligence.",
    ),
    Book(
      id: 9,
      title: "Cyber Security 101",
      author: "Kevin Mitnick",
      category: "Tech",
      branch: "Tech Hub 💻",
      imagePath: "assets/images/introduction-to-cyber-security.jpg",
      isNew: false,
      isPremiumBook: false,
      stock: 4,
      shelf: "Aisle 5-D",
      description: "Protect your digital identity.",
    ),
    Book(
      id: 10,
      title: "The Lean Startup",
      author: "Eric Ries",
      category: "Business",
      branch: "Tech Hub 💻",
      imagePath: "assets/images/the-lean-startup.jpg",
      isNew: false,
      isPremiumBook: false,
      stock: 6,
      shelf: "Aisle 3-C",
      description: "Modern entrepreneurship principles.",
    ),

    // NORTH BRANCH
    Book(
      id: 11,
      title: "The Martian",
      author: "Andy Weir",
      category: "Fiction",
      branch: "North Branch 🌲",
      imagePath: "assets/images/the martian.jpg",
      isNew: true,
      isPremiumBook: true,
      stock: 1,
      shelf: "Aisle 2-C",
      description: "Survival on the red planet.",
    ),
    Book(
      id: 12,
      title: "Basketball Legends",
      author: "Kobe Bryant",
      category: "Sports",
      branch: "North Branch 🌲",
      imagePath: "assets/images/basketball legends.jpg",
      isNew: true,
      isPremiumBook: false,
      stock: 3,
      shelf: "Aisle 6-A",
      description: "The Mamba Mentality and legends.",
    ),
    Book(
      id: 13,
      title: "Football Tactics",
      author: "Pep Guardiola",
      category: "Sports",
      branch: "North Branch 🌲",
      imagePath: "assets/images/football tactics.jpg",
      isNew: false,
      isPremiumBook: true,
      stock: 2,
      shelf: "Aisle 6-B",
      description: "Advanced strategies of the beautiful game.",
    ),
    Book(
      id: 14,
      title: "World War II",
      author: "Winston Churchill",
      category: "History",
      branch: "North Branch 🌲",
      imagePath: "assets/images/world war 2.jpg",
      isNew: false,
      isPremiumBook: false,
      stock: 5,
      shelf: "Aisle 4-B",
      description: "Memoirs of the Second World War.",
    ),
    Book(
      id: 15,
      title: "Dune",
      author: "Frank Herbert",
      category: "Fiction",
      branch: "North Branch 🌲",
      imagePath: "assets/images/dune.jpg",
      isNew: false,
      isPremiumBook: false,
      stock: 7,
      shelf: "Aisle 2-A",
      description: "The epic sci-fi masterpiece.",
    ),
  ];

  ThemeMode themeMode = ThemeMode.light;
  double fontSizeScale = 1.0;
  Locale locale = const Locale('en');
  final List<Transaction> _history = [];
  bool showTutorial = true;
  final Set<String> _shownTutorials = {};

  bool shouldShowTutorial(String key) {
    if (!showTutorial) return false;
    return !_shownTutorials.contains(key);
  }

  void completeTutorial(String key) {
    _shownTutorials.add(key);
    notifyListeners();
  }

  void finishTutorial() {
    showTutorial = false;
    _shownTutorials.addAll(["main", "history", "settings", "bookDetail", "profile", "plan", "branch", "journal", "goal", "donate", "help"]);
    notifyListeners();
  }

  void restartTutorial() {
    showTutorial = true;
    _shownTutorials.clear();
    notifyListeners();
  }

  List<Transaction> get history => _history;
  List<Book> get newArrivals =>
      _allBooks.where((b) => b.isNew && b.branch == selectedBranch).toList();
  List<Book> get wishlistBooks => _allBooks
      .where((b) => currentUser?.wishlist.contains(b.id) ?? false)
      .toList();
  int get returnedBooksCount =>
      _history.where((t) => t.status == "Returned").length;

  List<Book> get filteredBooks {
    return _allBooks.where((b) {
      final matchesBranch = b.branch == selectedBranch;
      final matchesCategory =
          selectedCategory == "All" || b.category == selectedCategory;
      final matchesSearch =
          b.title.toLowerCase().contains(searchQuery.toLowerCase()) ||
          b.author.toLowerCase().contains(searchQuery.toLowerCase());
      return matchesBranch && matchesCategory && matchesSearch;
    }).toList();
  }

  void updateSearch(String query) {
    searchQuery = query;
    notifyListeners();
  }

  void setCategory(String category) {
    selectedCategory = category;
    notifyListeners();
  }

  void setBranch(String b) {
    selectedBranch = b;
    notifyListeners();
  }

  void upgradePlan(String pName, bool isPre) {
    if (currentUser != null) {
      currentUser!.plan = pName;
      currentUser!.isPremium = isPre;
      notifyListeners();
    }
  }

  void updateFontSize(double v) {
    fontSizeScale = v;
    notifyListeners();
  }

  void changeLanguage(String c) {
    locale = Locale(c);
    notifyListeners();
  }

  void toggleTheme(bool d) {
    themeMode = d ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  void toggleColorBlind(bool v) {
    isColorBlindMode = v;
    notifyListeners();
  }

  void addJournalEntry(String entry, String? bookTitle, {String mood = "📝", String type = "Thought"}) {
    if (currentUser != null && entry.isNotEmpty) {
      currentUser!.journalEntries.insert(
        0,
        JournalEntry(
          id: DateTime.now().toString(),
          date: DateFormat('dd MMM yyyy').format(DateTime.now()),
          content: entry,
          mood: mood,
          type: type,
          bookTitle: bookTitle,
        ),
      );
      notifyListeners();
    }
  }

  void updateJournalEntry(String id, String newContent) {
    if (currentUser != null) {
      final idx = currentUser!.journalEntries.indexWhere((e) => e.id == id);
      if (idx != -1) {
        currentUser!.journalEntries[idx].content = newContent;
        notifyListeners();
      }
    }
  }

  void setReadingGoal(int goal) {
    if (currentUser != null) {
      currentUser!.readingGoal = goal;
      notifyListeners();
    }
  }

  void toggleWishlist(int bookId) {
    if (currentUser != null) {
      if (currentUser!.wishlist.contains(bookId)) {
        currentUser!.wishlist.remove(bookId);
      } else {
        currentUser!.wishlist.add(bookId);
      }
      notifyListeners();
    }
  }

  void submitReview(int bookId, double rating, String comment) {
    final idx = _allBooks.indexWhere((b) => b.id == bookId);
    if (idx != -1 && currentUser != null) {
      _allBooks[idx].userReviews.add(
        Review(
          userName: currentUser!.name,
          rating: rating,
          comment: comment,
          date: DateTime.now(),
        ),
      );
      notifyListeners();
    }
  }

  void updateProfile(
    String n,
    String e,
    String ph,
    String g,
    String ps,
    String pic,
    String fav,
    String dob,
  ) {
    if (currentUser != null) {
      currentUser!.name = n;
      currentUser!.email = e;
      currentUser!.phone = ph;
      currentUser!.gender = g;
      currentUser!.password = ps;
      currentUser!.profilePic = pic;
      currentUser!.favGenre = fav;
      currentUser!.dob = dob;
      notifyListeners();
    }
  }

  void incrementDonation() {
    if (currentUser != null) {
      currentUser!.donatedCount++;
      notifyListeners();
    }
  }

  void reserveBook(int id) {
    final idx = _allBooks.indexWhere((b) => b.id == id);
    if (idx != -1 && _allBooks[idx].stock > 0) {
      _allBooks[idx].stock--;
      _history.add(
        Transaction(
          bookId: id,
          borrowDate: DateTime.now(),
          dueDate: DateTime.now().add(const Duration(days: 14)),
          status: "Pending Pickup",
        ),
      );
      notifyListeners();
    }
  }

  void verifyPickup(int bookId) {
    final idx = _history.indexWhere(
      (t) => t.bookId == bookId && t.status == "Pending Pickup",
    );
    if (idx != -1) {
      _history[idx].status = "In Hand";
      notifyListeners();
    }
  }

  void returnBook(int id) {
    final idx = _allBooks.indexWhere((b) => b.id == id);
    final txIdx = _history.indexWhere(
      (t) => t.bookId == id && t.status == "In Hand",
    );
    if (idx != -1 && txIdx != -1) {
      _allBooks[idx].stock++;
      _history[txIdx].status = "Returned";
      notifyListeners();
    }
  }

  void login(String n, String e, String ph, String g, String ps, String fav) {
    currentUser = User(
      name: n,
      email: e,
      phone: ph,
      gender: g,
      password: ps,
      favGenre: fav,
    );
    restartTutorial();
    notifyListeners();
  }

  void upgradeToPremium() {
    if (currentUser != null) {
      currentUser!.isPremium = true;
      currentUser!.plan = "Libro Gold";
      notifyListeners();
    }
  }

  void downgradeToBasic() {
    if (currentUser != null) {
      currentUser!.isPremium = false;
      currentUser!.plan = "Basic Library";
      notifyListeners();
    }
  }

  void deleteAccount() {
    currentUser = null;
    _history.clear();
    notifyListeners();
  }
}

// --- SCREENS ---

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});
  @override
  Widget build(BuildContext context) {
    Future.delayed(const Duration(seconds: 3), () {
      if (context.mounted) {
        Navigator.pushReplacement(
          context,
          PageRouteBuilder(
            transitionDuration: const Duration(milliseconds: 800),
            pageBuilder: (_, __, ___) => const AuthScreen(),
            transitionsBuilder: (_, anim, __, child) => FadeTransition(opacity: anim, child: child),
          ),
        );
      }
    });
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Theme.of(context).colorScheme.primary, Theme.of(context).colorScheme.primaryContainer],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Hero(
              tag: 'logo',
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, 10)),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.asset('assets/images/logo.jpeg', width: 100, height: 100, fit: BoxFit.cover),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              "Libro.",
              style: GoogleFonts.plusJakartaSans(
                fontSize: 40,
                fontWeight: FontWeight.w800,
                color: Colors.white,
                letterSpacing: -1,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Your Modern Library Partner",
              style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});
  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool isLogin = true;
  final _formKey = GlobalKey<FormState>();
  final _n = TextEditingController();
  final _e = TextEditingController();
  final _ph = TextEditingController();
  final _p = TextEditingController();
  final _cp = TextEditingController();
  String _gender = "Male";
  String _fav = "Fiction";

  @override
  void dispose() {
    _n.dispose(); _e.dispose(); _ph.dispose(); _p.dispose(); _cp.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        children: [
          // Elegant Background Gradient
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  colorScheme.primary,
                  colorScheme.primary.withOpacity(0.8),
                  colorScheme.surface,
                ],
                stops: const [0.0, 0.3, 0.7],
              ),
            ),
          ),
          
          // Subtle Decorative elements
          Positioned(
            top: -50,
            right: -50,
            child: CircleAvatar(radius: 100, backgroundColor: Colors.white.withOpacity(0.05)),
          ),
          Positioned(
            bottom: 100,
            left: -30,
            child: CircleAvatar(radius: 60, backgroundColor: colorScheme.primary.withOpacity(0.1)),
          ),

          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(28),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Brand Identity
                    Hero(
                      tag: 'logo',
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, 10)),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(100),
                          child: Image.asset('assets/images/logo.jpeg', width: 90, height: 90, fit: BoxFit.cover),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      isLogin ? "Welcome Back" : "Create Account",
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 32,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                        letterSpacing: -0.5,
                      ),
                    ),
                    Text(
                      isLogin ? "Sign in to continue your journey" : "Join the modern library community",
                      style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 16),
                    ),
                    const SizedBox(height: 48),

                    // Auth Card
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(32),
                        boxShadow: [
                          BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 30, offset: const Offset(0, 15)),
                        ],
                      ),
                      padding: const EdgeInsets.all(32),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            if (!isLogin) ...[
                              _buildTextField(_n, "Full Name", Icons.person_outline_rounded),
                              const SizedBox(height: 16),
                              _buildTextField(_ph, "Phone Number", Icons.phone_outlined, type: TextInputType.phone),
                              const SizedBox(height: 16),
                              Row(
                                children: [
                                  Expanded(
                                    child: DropdownButtonFormField<String>(
                                      value: _gender,
                                      elevation: 8,
                                      decoration: _inputDecoration("Gender"),
                                      items: ["Male", "Female"].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                                      onChanged: (v) => setState(() => _gender = v!),
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: DropdownButtonFormField<String>(
                                      value: _fav,
                                      elevation: 8,
                                      decoration: _inputDecoration("Favorite"),
                                      items: ["Fiction", "Tech", "Business", "History", "Sports"].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                                      onChanged: (v) => setState(() => _fav = v!),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                            ],
                            _buildTextField(_e, "Email Address", Icons.email_outlined, type: TextInputType.emailAddress),
                            const SizedBox(height: 16),
                            _buildTextField(_p, "Password", Icons.lock_outline_rounded, obscure: true),
                            if (!isLogin) ...[
                              const SizedBox(height: 16),
                              _buildTextField(_cp, "Confirm Password", Icons.lock_reset_rounded, obscure: true),
                            ],
                            const SizedBox(height: 32),
                            ElevatedButton(
                              onPressed: _handleSubmit,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: colorScheme.primary,
                                foregroundColor: Colors.white,
                                minimumSize: const Size(double.infinity, 60),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                                elevation: 0,
                              ),
                              child: Text(isLogin ? "Sign In" : "Register", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                            ),
                            const SizedBox(height: 20),
                            TextButton(
                              onPressed: () => setState(() => isLogin = !isLogin),
                              child: Text(
                                isLogin ? "New user? Create an account" : "Have an account? Sign in",
                                style: TextStyle(color: colorScheme.primary, fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(TextEditingController ctrl, String label, IconData icon, {bool obscure = false, TextInputType? type}) {
    return TextFormField(
      controller: ctrl,
      obscureText: obscure,
      keyboardType: type,
      decoration: _inputDecoration(label, icon: icon),
      validator: (v) => v!.isEmpty ? "Required field" : null,
    );
  }

  InputDecoration _inputDecoration(String label, {IconData? icon}) {
    return InputDecoration(
      labelText: label,
      prefixIcon: icon != null ? Icon(icon, size: 22) : null,
      filled: true,
      fillColor: Colors.grey.shade50,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: Theme.of(context).colorScheme.primary, width: 1.5)),
      floatingLabelStyle: TextStyle(color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.bold),
    );
  }

  void _handleSubmit() {
    if (_formKey.currentState!.validate()) {
      if (!isLogin && _p.text != _cp.text) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Passwords do not match")));
        return;
      }
      context.read<LibraryProvider>().login(
        _n.text.isEmpty ? "User" : _n.text,
        _e.text,
        _ph.text,
        _gender,
        _p.text,
        _fav,
      );
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const MainWrapper()));
    }
  }
}

class MainWrapper extends StatefulWidget {
  const MainWrapper({super.key});
  @override
  State<MainWrapper> createState() => _MainWrapperState();
}

class _MainWrapperState extends State<MainWrapper> {
  int _idx = 1;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startTutorial();
    });
  }

  void _startTutorial() {
    final p = context.read<LibraryProvider>();
    if (!p.shouldShowTutorial("main")) return;

    List<TargetFocus> targets = [
      TargetFocus(
        identify: "sidebar",
        keyTarget: TutorialKeys.mainSidebar,
        shape: ShapeLightFocus.RRect,
        radius: 8,
        contents: [
          TargetContent(
            align: ContentAlign.bottom,
            builder: (context, controller) => LibroTutorials.content(context,
              "Navigation Hub", 
              "This is your main gateway. Open this menu to manage your profile, view history, write in your journal, and set reading goals.",
              controller,
            ),
          ),
        ],
      ),
      TargetFocus(
        identify: "search",
        keyTarget: TutorialKeys.homeSearch,
        shape: ShapeLightFocus.RRect,
        radius: 10,
        contents: [
          TargetContent(
            align: ContentAlign.bottom,
            builder: (context, controller) => LibroTutorials.content(context,
              "Instant Search", 
              "Looking for something specific? Quickly find any book by title or author. It searches across all library branches instantly.",
              controller,
            ),
          ),
        ],
      ),
      TargetFocus(
        identify: "category",
        keyTarget: TutorialKeys.homeCategory,
        shape: ShapeLightFocus.RRect,
        radius: 10,
        contents: [
          TargetContent(
            align: ContentAlign.bottom,
            builder: (context, controller) => LibroTutorials.content(context,
              "Smart Filters", 
              "Narrow down your choices by genre. Whether you want Tech, Fiction, or Business, just tap a chip to filter the collection.",
              controller,
            ),
          ),
        ],
      ),
      TargetFocus(
        identify: "book",
        keyTarget: TutorialKeys.homeBookItem,
        shape: ShapeLightFocus.RRect,
        radius: 12,
        contents: [
          TargetContent(
            align: ContentAlign.top,
            builder: (context, controller) => LibroTutorials.content(context,
              "Discover Books", 
              "Tap any book cover to see full details, check current stock levels, and reserve a physical copy for pickup.",
              controller,
            ),
          ),
        ],
      ),
      TargetFocus(
        identify: "nav",
        keyTarget: TutorialKeys.mainBottomNav,
        shape: ShapeLightFocus.RRect,
        radius: 0,
        contents: [
          TargetContent(
            align: ContentAlign.top,
            builder: (context, controller) => LibroTutorials.content(context,
              "Quick Access", 
              "Use these tabs to see your current books, explore the library, or customize your app experience in Settings.",
              controller,
            ),
          ),
        ],
      ),
    ];

    LibroTutorials.show(context, targets, onComplete: p.completeTutorial, key: "main");
  }

  void _startHistoryTutorial() {
    final p = context.read<LibraryProvider>();
    if (!p.shouldShowTutorial("history")) return;

    List<TargetFocus> targets = [
      TargetFocus(
        identify: "history",
        keyTarget: TutorialKeys.historyItem,
        shape: ShapeLightFocus.RRect,
        radius: 20,
        contents: [
          TargetContent(
            align: ContentAlign.bottom,
            builder: (context, controller) => LibroTutorials.content(context,
              "Tracking Your Reads", 
              "This is your reading history. Here you can see current status of physical books, return them, or read digital copies of your past borrows.",
              controller,
            ),
          ),
        ],
      ),
    ];

    LibroTutorials.show(context, targets, onComplete: p.completeTutorial, key: "history");
  }

  void _startSettingsTutorial() {
    final p = context.read<LibraryProvider>();
    if (!p.shouldShowTutorial("settings")) return;

    List<TargetFocus> targets = [
      TargetFocus(
        identify: "settings",
        keyTarget: TutorialKeys.settingsAppearance,
        shape: ShapeLightFocus.RRect,
        radius: 16,
        contents: [
          TargetContent(
            align: ContentAlign.bottom,
            builder: (context, controller) => LibroTutorials.content(context,
              "Personalize Your App", 
              "Adjust the look and feel here. Switch to Dark Mode or enable Colorblind Mode for better accessibility.",
              controller,
            ),
          ),
        ],
      ),
    ];

    LibroTutorials.show(context, targets, onComplete: p.completeTutorial, key: "settings");
  }


  @override
  Widget build(BuildContext context) {
    if (context.watch<LibraryProvider>().currentUser == null) {
      Future.microtask(() => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const AuthScreen())));
    }
    final colorScheme = Theme.of(context).colorScheme;

    final List<Widget> pages = [
      const MyBooksScreen(),
      const HomeScreen(),
      const SettingsPage(),
    ];

    return Scaffold(
      drawer: const SidebarDrawer(),
      appBar: AppBar(
        leading: Builder(
          builder: (context) => IconButton(
            key: TutorialKeys.mainSidebar,
            icon: const Icon(Icons.menu_rounded),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        title: Text("LIBRO", style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w800, letterSpacing: 1)),
        centerTitle: true,
      ),
      body: IndexedStack(
        index: _idx,
        children: pages,
      ),
      floatingActionButton: _idx == 1
          ? FloatingActionButton.extended(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const DonatePage())),
              label: const Text("Donate"),
              icon: const Icon(Icons.volunteer_activism_rounded),
              backgroundColor: colorScheme.primary,
              foregroundColor: Colors.white,
            )
          : null,
      bottomNavigationBar: Container(
        key: TutorialKeys.mainBottomNav,
        decoration: BoxDecoration(
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -5))],
        ),
        child: BottomNavigationBar(
          currentIndex: _idx,
          onTap: (v) {
            setState(() => _idx = v);
            if (v == 0) _startHistoryTutorial();
            if (v == 2) _startSettingsTutorial();
          },
          selectedItemColor: colorScheme.primary,
          unselectedItemColor: Colors.grey,
          showUnselectedLabels: true,
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.collections_bookmark_outlined), activeIcon: Icon(Icons.collections_bookmark), label: "My Books"),
            BottomNavigationBarItem(icon: Icon(Icons.explore_outlined), activeIcon: Icon(Icons.explore), label: "Explore"),
            BottomNavigationBarItem(icon: Icon(Icons.settings_outlined), activeIcon: Icon(Icons.settings), label: "Settings"),
          ],
        ),
      ),
    );
  }
}

class SidebarDrawer extends StatefulWidget {
  const SidebarDrawer({super.key});
  @override
  State<SidebarDrawer> createState() => _SidebarDrawerState();
}

class _SidebarDrawerState extends State<SidebarDrawer> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _startTutorial());
  }

  void _startTutorial() {
    final p = context.read<LibraryProvider>();
    if (!p.shouldShowTutorial("sidebar")) return;

    List<TargetFocus> targets = [
      TargetFocus(
        identify: "drawerProfile",
        keyTarget: TutorialKeys.drawerProfile,
        shape: ShapeLightFocus.RRect,
        radius: 12,
        contents: [
          TargetContent(
            align: ContentAlign.bottom,
            builder: (context, controller) => LibroTutorials.content(context,
              "Manage Profile", 
              "Update your personal details, change your profile picture, and manage app preferences here.",
              controller,
            ),
          ),
        ],
      ),
      TargetFocus(
        identify: "drawerMembership",
        keyTarget: TutorialKeys.drawerMembership,
        shape: ShapeLightFocus.RRect,
        radius: 12,
        contents: [
          TargetContent(
            align: ContentAlign.bottom,
            builder: (context, controller) => LibroTutorials.content(context,
              "Membership Status", 
              "Check your current plan, view benefits, or upgrade to access diverse library features.",
              controller,
            ),
          ),
        ],
      ),
      TargetFocus(
        identify: "drawerBranch",
        keyTarget: TutorialKeys.drawerBranch,
        shape: ShapeLightFocus.RRect,
        radius: 12,
        contents: [
          TargetContent(
            align: ContentAlign.bottom,
            builder: (context, controller) => LibroTutorials.content(context,
              "Find Your Local Branch", 
              "We have multiple locations. Switch branches here to see available books at different libraries across the city.",
              controller,
            ),
          ),
        ],
      ),
    ];

    LibroTutorials.show(context, targets, onComplete: (k) => p.completeTutorial(k), key: "sidebar");
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<LibraryProvider>();
    final colorScheme = Theme.of(context).colorScheme;
    final u = p.currentUser;

    return Drawer(
      backgroundColor: colorScheme.surface,
      child: Column(
        children: [
          // Custom Header
          Container(
            padding: const EdgeInsets.fromLTRB(24, 60, 24, 32),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [colorScheme.primary, colorScheme.secondary],
              ),
              boxShadow: [BoxShadow(color: colorScheme.primary.withOpacity(0.3), blurRadius: 15, offset: const Offset(0, 5))],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(3),
                      decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                      child: CircleAvatar(radius: 35, backgroundColor: colorScheme.primaryContainer, child: Text(u?.profilePic ?? "👤", style: const TextStyle(fontSize: 32))),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(u?.name ?? "Guest", style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold, letterSpacing: -0.5)),
                          Text(u?.email ?? "Sign in to sync", style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 13)),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    _headerBadge(u?.plan ?? "Basic", Colors.white.withOpacity(0.2)),
                    const SizedBox(width: 8),
                    _headerBadge("${p.returnedBooksCount} Read", Colors.white.withOpacity(0.2)),
                  ],
                ),
              ],
            ),
          ),
          
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
              children: [
                _drawerSection("Personal Library"),
                _sidebarLink(context, Icons.person_outline_rounded, "Profile Settings", "Account & Privacy", () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfilePage())), key: TutorialKeys.drawerProfile),
                _sidebarLink(context, Icons.workspace_premium_rounded, "Membership", u?.plan ?? "Free Plan", () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PlanPage())), color: Colors.amber, key: TutorialKeys.drawerMembership),
                _sidebarLink(context, Icons.map_outlined, "Library Branch", p.selectedBranch, () => _showLocationPicker(context, p), key: TutorialKeys.drawerBranch),
                
                const Padding(padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12), child: Divider()),
                
                _drawerSection("Reading Tools"),
                _sidebarLink(context, Icons.book_rounded, "Reading Journal", "Thoughts & Reviews", () => Navigator.push(context, MaterialPageRoute(builder: (_) => const JournalPage()))),
                _sidebarLink(context, Icons.stars_rounded, "Reading Goals", "Track Your Progress", () => Navigator.push(context, MaterialPageRoute(builder: (_) => const GoalPage()))),
                _sidebarLink(context, Icons.volunteer_activism_rounded, "Donate a Book", "Give back to community", () => Navigator.push(context, MaterialPageRoute(builder: (_) => const DonatePage()))),
                _sidebarLink(context, Icons.help_outline_rounded, "Support & Help", "FAQs and Tutorials", () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TutorialPage()))),
                _sidebarLink(context, Icons.refresh_rounded, "Repeat Onboarding", "Start the guide again", () { p.restartTutorial(); Navigator.pop(context); }, color: Colors.teal),
              ],
            ),
          ),
          
          Padding(
            padding: const EdgeInsets.all(24),
            child: ElevatedButton.icon(
              onPressed: () => _confirmLogout(context, p),
              icon: const Icon(Icons.logout_rounded, size: 20),
              label: const Text("Sign Out"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.shade50,
                foregroundColor: Colors.red,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                elevation: 0,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _headerBadge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(20)),
      child: Text(text, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
    );
  }

  Widget _drawerSection(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      child: Text(title.toUpperCase(), style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: Colors.grey, letterSpacing: 1.2)),
    );
  }

  Widget _sidebarLink(BuildContext ctx, IconData icon, String title, String subtitle, VoidCallback onTap, {Color? color, Key? key}) {
    return ListTile(
      key: key,
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(color: (color ?? Colors.blueGrey).withOpacity(0.08), borderRadius: BorderRadius.circular(10)),
        child: Icon(icon, color: color ?? Colors.blueGrey, size: 22),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
      subtitle: Text(subtitle, style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
      onTap: onTap,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(title.toUpperCase(), style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: Colors.grey, letterSpacing: 1.5)),
    );
  }

  Widget _drawerItem({required IconData icon, required String title, String? subtitle, Color? iconColor, required VoidCallback onTap}) {
    return ListTile(
      leading: Icon(icon, color: iconColor),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: subtitle != null ? Text(subtitle) : null,
      onTap: onTap,
      dense: true,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 24),
    );
  }

  void _showLocationPicker(BuildContext context, LibraryProvider p) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => StatefulBuilder(
        builder: (context, setST) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!p.shouldShowTutorial("branch")) return;
            List<TargetFocus> targets = [
              TargetFocus(
                identify: "branchPicker",
                keyTarget: TutorialKeys.branchPicker,
                contents: [
                  TargetContent(
                    align: ContentAlign.top,
                    builder: (context, controller) => LibroTutorials.content(context,
                      "Choose Your Library", 
                      "Select your preferred branch. The book collection and availability will update based on your selection.",
                      controller,
                    ),
                  ),
                ],
              ),
            ];
            LibroTutorials.show(context, targets, onComplete: p.completeTutorial, key: "branch");
          });
          
          return Padding(
            key: TutorialKeys.branchPicker,
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Select Library Branch", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                ...["Central Library 🏛️", "Tech Hub 💻", "North Branch 🌲"].map((loc) => ListTile(
                  title: Text(loc),
                  trailing: p.selectedBranch == loc ? const Icon(Icons.check_circle, color: Colors.green) : null,
                  onTap: () { p.setBranch(loc); Navigator.pop(context); },
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                )),
              ],
            ),
          );
        },
      ),
    );
  }

  void _confirmLogout(BuildContext context, LibraryProvider p) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Confirm Logout"),
        content: const Text("Are you sure you want to log out?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text("Cancel")),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
            onPressed: () { p.deleteAccount(); Navigator.pop(ctx); },
            child: const Text("Logout"),
          ),
        ],
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Color _getStockColor(int stock) => stock > 5 ? Colors.green : (stock > 0 ? Colors.orange : Colors.red);

  @override
  Widget build(BuildContext context) {
    final p = context.watch<LibraryProvider>();
    final genres = ["All", "Fiction", "Tech", "Business", "History", "Sports"];
    final colorScheme = Theme.of(context).colorScheme;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          "Hi, ${p.currentUser?.name ?? 'Reader'} 👋",
          style: GoogleFonts.plusJakartaSans(fontSize: 24, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 4),
        Text("What would you like to read today?", style: TextStyle(color: Colors.grey.shade600, fontSize: 14)),
        const SizedBox(height: 24),
        
        // Modern Search Bar
        Container(
          key: TutorialKeys.homeSearch,
          decoration: BoxDecoration(
            color: colorScheme.surface,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 12, offset: const Offset(0, 4))],
          ),
          child: TextField(
            onChanged: (v) => p.updateSearch(v),
            decoration: InputDecoration(
              hintText: "Search books, authors...",
              prefixIcon: Icon(Icons.search_rounded, color: colorScheme.primary),
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              fillColor: Colors.transparent,
            ),
          ),
        ),
        const SizedBox(height: 24),

        // Categories
        SingleChildScrollView(
          key: TutorialKeys.homeCategory,
          scrollDirection: Axis.horizontal,
          child: Row(
            children: genres.map((g) => Padding(
              padding: const EdgeInsets.only(right: 12),
              child: ChoiceChip(
                label: Text(g),
                selected: p.selectedCategory == g,
                onSelected: (s) => p.setCategory(g),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                showCheckmark: false,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              ),
            )).toList(),
          ),
        ),
        const SizedBox(height: 32),

        // Wishlist
        if (p.wishlistBooks.isNotEmpty) ...[
          _sectionHeader("My Wishlist", "❤️"),
          const SizedBox(height: 16),
          SizedBox(
            height: 180,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: p.wishlistBooks.length,
              itemBuilder: (ctx, i) {
                final b = p.wishlistBooks[i];
                return _BookCard(book: b, size: 120);
              },
            ),
          ),
          const SizedBox(height: 32),
        ],

        // New Arrivals
        if (p.newArrivals.isNotEmpty) ...[
          _sectionHeader("New Arrivals", "✨"),
          const SizedBox(height: 16),
          SizedBox(
            height: 220,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: p.newArrivals.length,
              itemBuilder: (ctx, i) {
                final b = p.newArrivals[i];
                return Padding(
                  key: i == 0 ? TutorialKeys.homeBookItem : null,
                  padding: const EdgeInsets.only(right: 16),
                  child: _BookCard(book: b, size: 140, showLabel: true),
                );
              },
            ),
          ),
          const SizedBox(height: 32),
        ],

        _sectionHeader("Explore Library", "📚"),
        const SizedBox(height: 16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.65,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: p.filteredBooks.length,
          itemBuilder: (ctx, i) {
            final b = p.filteredBooks[i];
            return _BookGridItem(book: b, stockColor: _getStockColor(b.stock));
          },
        ),
      ],
    );
  }

  Widget _sectionHeader(String title, String emoji) {
    return Row(
      children: [
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
        const SizedBox(width: 8),
        Text(emoji, style: const TextStyle(fontSize: 18)),
      ],
    );
  }
}

class _BookCard extends StatelessWidget {
  final Book book;
  final double size;
  final bool showLabel;
  const _BookCard({required this.book, required this.size, this.showLabel = false});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => BookDetailPage(book: book))),
      child: Container(
        width: size,
        margin: const EdgeInsets.only(right: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 8, offset: const Offset(0, 4))],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Hero(
                    tag: 'book-${book.id}-list',
                    child: Image.asset(book.imagePath, fit: BoxFit.cover),
                  ),
                ),
              ),
            ),
            if (showLabel) ...[
              const SizedBox(height: 8),
              Text(book.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13), maxLines: 1, overflow: TextOverflow.ellipsis),
              Text(book.author, style: const TextStyle(color: Colors.grey, fontSize: 11), maxLines: 1, overflow: TextOverflow.ellipsis),
            ]
          ],
        ),
      ),
    );
  }
}

class _BookGridItem extends StatelessWidget {
  final Book book;
  final Color stockColor;
  const _BookGridItem({required this.book, required this.stockColor});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => BookDetailPage(book: book))),
      child: Container(
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey.withOpacity(0.1)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                    child: Hero(
                      tag: 'book-${book.id}',
                      child: Image.asset(book.imagePath, fit: BoxFit.cover),
                    ),
                  ),
                  if (book.isPremiumBook)
                    Positioned(
                      top: 8, left: 8,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(color: Colors.amber, shape: BoxShape.circle),
                        child: const Icon(Icons.star_rounded, color: Colors.white, size: 14),
                      ),
                    ),
                  if (book.isNew)
                    Positioned(
                      top: 8, right: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(color: colorScheme.primary, borderRadius: BorderRadius.circular(8)),
                        child: const Text("NEW", style: TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.w900)),
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(book.title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13), maxLines: 1, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Container(width: 6, height: 6, decoration: BoxDecoration(color: stockColor, shape: BoxShape.circle)),
                      const SizedBox(width: 6),
                      Text("Stock: ${book.stock}", style: TextStyle(color: Colors.grey.shade600, fontSize: 11, fontWeight: FontWeight.w600)),
                    ],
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

class BookDetailPage extends StatefulWidget {
  final Book book;
  final Transaction? transaction;
  const BookDetailPage({super.key, required this.book, this.transaction});
  @override
  State<BookDetailPage> createState() => _BookDetailPageState();
}

class _BookDetailPageState extends State<BookDetailPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _startTutorial());
  }

  void _startTutorial() {
    final p = context.read<LibraryProvider>();
    if (!p.shouldShowTutorial("bookDetail")) return;

    List<TargetFocus> targets = [
      TargetFocus(
        identify: "bookActions",
        keyTarget: TutorialKeys.bookDetailActions,
        shape: ShapeLightFocus.RRect,
        radius: 24,
        paddingFocus: 0,
        contents: [
          TargetContent(
            align: ContentAlign.top,
            builder: (context, controller) => LibroTutorials.content(context,
              "Borrow or Read", 
              "Ready to dive in? Choose 'Read Online' for instant digital access or 'Reserve' to pick up a physical copy from the library.",
              controller,
            ),
          ),
        ],
      ),
    ];

    LibroTutorials.show(context, targets, onComplete: p.completeTutorial, key: "bookDetail");
  }

  @override
  Widget build(BuildContext context) {
    final book = widget.book;
    final transaction = widget.transaction;
    final p = context.watch<LibraryProvider>();
    final colorScheme = Theme.of(context).colorScheme;
    final canRead = !book.isPremiumBook || (p.currentUser?.isPremium ?? false);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 400,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Hero(tag: 'book-${book.id}', child: Image.asset(book.imagePath, fit: BoxFit.cover)),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.black.withOpacity(0.3), Colors.transparent, Colors.white],
                        stops: const [0, 0.5, 1],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            leading: Padding(
              padding: const EdgeInsets.only(left: 8),
              child: CircleAvatar(
                backgroundColor: Colors.white.withOpacity(0.5),
                child: const BackButton(color: Colors.black),
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: CircleAvatar(
                  backgroundColor: Colors.white.withOpacity(0.5),
                  child: IconButton(
                    icon: Icon(p.currentUser!.wishlist.contains(book.id) ? Icons.favorite : Icons.favorite_border, color: Colors.red),
                    onPressed: () => p.toggleWishlist(book.id),
                  ),
                ),
              ),
              const SizedBox(width: 8),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(book.title, style: GoogleFonts.plusJakartaSans(fontSize: 28, fontWeight: FontWeight.w800)),
                            const SizedBox(height: 4),
                            Text("by ${book.author}", style: TextStyle(fontSize: 18, color: Colors.grey.shade600, fontWeight: FontWeight.w500)),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(color: Colors.amber.shade50, borderRadius: BorderRadius.circular(12)),
                        child: Row(
                          children: [
                            const Icon(Icons.star_rounded, color: Colors.amber, size: 20),
                            const SizedBox(width: 4),
                            Text(book.avgRating.toStringAsFixed(1), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  
                  // Stats Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _statItem(Icons.menu_book_rounded, "Genre", book.category),
                      _statItem(
                        Icons.inventory_2_outlined,
                        "Stock",
                        "${book.stock}",
                        color: book.stock == 0
                            ? Colors.red
                            : (book.stock <= 3 ? Colors.orange : Colors.green),
                      ),
                      _statItem(Icons.location_on_outlined, "Branch", book.branch),
                    ],
                  ),
                  
                  const SizedBox(height: 32),
                  const Text("About this book", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 12),
                  Text(book.description, style: TextStyle(fontSize: 15, height: 1.6, color: Colors.grey.shade800)),
                  
                  const SizedBox(height: 32),
                  if (transaction != null) ...[
                    _infoCard("Borrowing Details", [
                      _row("Borrow Date", DateFormat('dd MMM yyyy').format(transaction!.borrowDate)),
                      _row("Due Date", DateFormat('dd MMM yyyy').format(transaction!.dueDate)),
                      _row("Overdue Fine", "RM ${transaction!.fine.toStringAsFixed(2)}", color: Colors.red),
                    ]),
                    const SizedBox(height: 32),
                  ],
                  
                  _infoCard("Library Location", [
                    _row("Shelf", book.shelf),
                    _row("Pickup", "Counter 1, Ground Floor"),
                    _row("Return", "Main Return Box, Entrance"),
                  ]),
                  
                  const SizedBox(height: 32),
                  const Text("Reader Reviews", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 16),
                  if (book.userReviews.isEmpty)
                    const Text("No reviews yet. Be the first to review!")
                  else
                    ...book.userReviews.map((rev) => _ReviewCard(review: rev)),
                  
                  const SizedBox(height: 100), // Spacing for sticky bottom
                ],
              ),
            ),
          ),
        ],
      ),
      bottomSheet: Container(
        key: TutorialKeys.bookDetailActions,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: colorScheme.surface,
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -4))],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (transaction?.status == "Pending Pickup")
              _primaryButton(label: "Confirm Pickup at Counter", icon: Icons.qr_code_2_rounded, onPressed: () => _showQRDialog(context, p))
            else if (transaction?.status == "In Hand")
              _primaryButton(label: "Return Book & Review", icon: Icons.keyboard_return_rounded, color: Colors.green, onPressed: () {
                p.returnBook(book.id);
                _showReviewDialog(context, p);
              })
            else if (book.stock > 0)
              Row(
                children: [
                  Expanded(
                    child: _primaryButton(
                      label: canRead ? "Read Online" : "Unlock Premium",
                      icon: canRead ? Icons.chrome_reader_mode_rounded : Icons.workspace_premium_rounded,
                      onPressed: canRead ? () => _openRead(context, p, book) : () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PlanPage())),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _primaryButton(
                      label: "Reserve",
                      icon: Icons.bookmark_add_rounded,
                      color: Colors.black,
                      onPressed: () => _confirmAction(context, "Reserve", "Would you like to reserve this physical copy?", () => p.reserveBook(book.id)),
                    ),
                  ),
                ],
              )
            else
              _primaryButton(label: "Out of Stock", icon: Icons.info_outline_rounded, color: Colors.grey, onPressed: () {}),
          ],
        ),
      ),
    );
  }

  Widget _statItem(IconData icon, String label, String value, {Color? color}) {
    return Column(
      children: [
        Icon(icon, color: color ?? Colors.grey.shade400, size: 24),
        const SizedBox(height: 4),
        Text(value, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: color)),
        Text(label, style: TextStyle(color: Colors.grey.shade500, fontSize: 11)),
      ],
    );
  }

  Widget _infoCard(String title, List<Widget> children) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.grey.shade50, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.grey.shade200)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 12),
          ...children,
        ],
      ),
    );
  }

  Widget _row(String l, String v, {Color? color}) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(l, style: TextStyle(color: Colors.grey.shade600, fontSize: 14)),
        Text(v, style: TextStyle(fontWeight: FontWeight.w600, color: color, fontSize: 14)),
      ],
    ),
  );

  Widget _primaryButton({required String label, IconData? icon, Color color = const Color(0xFF1E3A8A), required VoidCallback onPressed}) {
    return ElevatedButton.icon(
      icon: icon != null ? Icon(icon, size: 20) : const SizedBox(),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 56),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 0,
      ),
      onPressed: onPressed,
    );
  }

  void _showQRDialog(BuildContext context, LibraryProvider p) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Text("Pickup QR Code"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("Present this code to the librarian at the counter."),
            const SizedBox(height: 24),
            const Icon(Icons.qr_code_2_rounded, size: 200, color: Colors.black),
            const SizedBox(height: 16),
            Text("Book ID: ${widget.book.id}", style: const TextStyle(fontWeight: FontWeight.bold, letterSpacing: 2)),
          ],
        ),
        actions: [
          TextButton(onPressed: () { p.verifyPickup(widget.book.id); Navigator.pop(ctx); }, child: const Text("Confirm Pickup")),
        ],
      ),
    );
  }

  void _showReviewDialog(BuildContext context, LibraryProvider p) {
    double r = 5.0;
    final ctrl = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Text("How was your read?"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            StatefulBuilder(
              builder: (ctx, setS) => Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (i) => IconButton(
                  icon: Icon(
                    i < r ? Icons.star_rounded : Icons.star_outline_rounded,
                    color: Colors.amber,
                    size: 40,
                  ),
                  onPressed: () => setS(() => r = i + 1.0),
                )),
              ),
            ),
            const SizedBox(height: 16),
            TextField(controller: ctrl, decoration: InputDecoration(hintText: "Write your review...", border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)))),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text("Skip")),
          ElevatedButton(onPressed: () { p.submitReview(widget.book.id, r, ctrl.text); Navigator.pop(ctx); Navigator.pop(context); }, child: const Text("Submit Review")),
        ],
      ),
    );
  }

  void _openRead(BuildContext ctx, LibraryProvider p, Book b) {
    Navigator.push(ctx, MaterialPageRoute(builder: (_) => Scaffold(
      appBar: AppBar(
        title: Text(b.title),
        actions: [IconButton(icon: const Icon(Icons.edit_note_rounded), onPressed: () => _showJournalDialog(ctx, p, b))],
      ),
      body: SingleChildScrollView(padding: const EdgeInsets.all(24), child: Text("${b.description}\n\n" * 10, style: const TextStyle(fontSize: 16, height: 1.8))),
    )));
  }

  void _showJournalDialog(BuildContext context, LibraryProvider p, Book b) {
    final ctrl = TextEditingController();
    bool addTitle = true;
    String mood = "📝";
    String type = "Thought";
    
    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setS) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          title: const Text("Digital Journal"),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: ["📝", "💭", "🔥", "❤️", "🤩"].map((m) => GestureDetector(
                    onTap: () => setS(() => mood = m),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(color: mood == m ? Colors.blue.withOpacity(0.1) : null, borderRadius: BorderRadius.circular(10), border: mood == m ? Border.all(color: Colors.blue) : null),
                      child: Text(m, style: const TextStyle(fontSize: 24)),
                    ),
                  )).toList(),
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  value: type,
                  decoration: const InputDecoration(labelText: "Entry Type"),
                  items: ["Thought", "Quote", "Summary", "Review"].map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
                  onChanged: (v) => setS(() => type = v!),
                ),
                const SizedBox(height: 16),
                TextField(controller: ctrl, maxLines: 4, decoration: InputDecoration(hintText: "Reflect on what you've read...", border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)))),
                CheckboxListTile(title: const Text("Mention book title"), value: addTitle, onChanged: (v) => setS(() => addTitle = v!), contentPadding: EdgeInsets.zero),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text("Cancel")),
            ElevatedButton(onPressed: () { p.addJournalEntry(ctrl.text, addTitle ? b.title : null, mood: mood, type: type); Navigator.pop(ctx); }, child: const Text("Save Entry")),
          ],
        ),
      ),
    );
  }

  void _confirmAction(BuildContext context, String title, String body, VoidCallback onConfirm) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Text(title),
        content: Text(body),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text("Maybe later")),
          ElevatedButton(onPressed: () { onConfirm(); Navigator.pop(ctx); }, child: const Text("Yes, proceed")),
        ],
      ),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  final Review review;
  const _ReviewCard({required this.review});
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 0,
      color: Colors.grey.shade50,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(review.userName, style: const TextStyle(fontWeight: FontWeight.bold)),
                Row(children: [const Icon(Icons.star_rounded, color: Colors.amber, size: 16), Text("${review.rating}")]),
              ],
            ),
            const SizedBox(height: 8),
            Text(review.comment, style: TextStyle(color: Colors.grey.shade700)),
          ],
        ),
      ),
    );
  }
}


// --- FEATURE PAGES ---

class JournalPage extends StatefulWidget {
  const JournalPage({super.key});
  @override
  State<JournalPage> createState() => _JournalPageState();
}

class _JournalPageState extends State<JournalPage> {
  String query = "";

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _startTutorial());
  }

  void _startTutorial() {
    final p = context.read<LibraryProvider>();
    if (!p.shouldShowTutorial("journal")) return;

    List<TargetFocus> targets = [
      TargetFocus(
        identify: "journalAdd",
        keyTarget: TutorialKeys.journalAdd,
        shape: ShapeLightFocus.Circle,
        contents: [
          TargetContent(
            align: ContentAlign.top,
            builder: (context, controller) => LibroTutorials.content(context,
              "Capture Your Thoughts", 
              "Don't lose those brilliant insights! Tap this button to record your thoughts, notes, or reviews while you read.",
              controller,
            ),
          ),
        ],
      ),
    ];

    LibroTutorials.show(context, targets, onComplete: p.completeTutorial, key: "journal");
  }
  
  @override
  Widget build(BuildContext context) {
    final p = context.watch<LibraryProvider>();
    final allEntries = p.currentUser?.journalEntries ?? [];
    final entries = allEntries.where((e) => e.content.toLowerCase().contains(query.toLowerCase()) || (e.bookTitle?.toLowerCase().contains(query.toLowerCase()) ?? false)).toList();
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text("Reading Journal")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              onChanged: (v) => setState(() => query = v),
              decoration: InputDecoration(
                hintText: "Search your thoughts...",
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: query.isNotEmpty ? IconButton(icon: const Icon(Icons.clear_rounded), onPressed: () => setState(() => query = "")) : null,
              ),
            ),
          ),
          Expanded(
            child: entries.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.notes_rounded, size: 64, color: Colors.grey.shade300),
                        const SizedBox(height: 16),
                        Text(query.isEmpty ? "No entries yet." : "No matches found.", style: TextStyle(color: Colors.grey.shade500)),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: entries.length,
                    itemBuilder: (ctx, i) {
                      final entry = entries[i];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: ListTile(
                          leading: CircleAvatar(backgroundColor: colorScheme.primary.withOpacity(0.05), child: Text(entry.mood, style: const TextStyle(fontSize: 20))),
                          title: Text(entry.content, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold)),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(entry.type, style: TextStyle(color: colorScheme.primary, fontSize: 11, fontWeight: FontWeight.bold)),
                              Text("${entry.date}${entry.bookTitle != null ? ' • ${entry.bookTitle}' : ''}", style: const TextStyle(fontSize: 12)),
                            ],
                          ),
                          trailing: const Icon(Icons.chevron_right_rounded, size: 20),
                          onTap: () => Navigator.push(ctx, MaterialPageRoute(builder: (_) => JournalDetailPage(entry: entry))),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        key: TutorialKeys.journalAdd,
        onPressed: () => _addEntry(context, p),
        child: const Icon(Icons.add_rounded),
      ),
    );
  }

  void _addEntry(BuildContext context, LibraryProvider p) {
    final ctrl = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("New Journal Entry"),
        content: TextField(controller: ctrl, maxLines: 5, decoration: const InputDecoration(hintText: "What's on your mind?")),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () {
              p.addJournalEntry(ctrl.text, null, mood: "📝", type: "Note");
              Navigator.pop(ctx);
            },
            child: const Text("Post"),
          ),
        ],
      ),
    );
  }
}

class JournalDetailPage extends StatefulWidget {
  final JournalEntry entry;
  const JournalDetailPage({super.key, required this.entry});
  @override
  State<JournalDetailPage> createState() => _JournalDetailPageState();
}

class _JournalDetailPageState extends State<JournalDetailPage> {
  late TextEditingController _ctrl;
  bool _edit = false;
  @override
  void initState() {
    super.initState();
    _ctrl = TextEditingController(text: widget.entry.content);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Entry Detail"),
        actions: [
          IconButton(
            icon: Icon(_edit ? Icons.save : Icons.edit),
            onPressed: () {
              if (_edit) {
                context.read<LibraryProvider>().updateJournalEntry(
                  widget.entry.id,
                  _ctrl.text,
                );
              }
              setState(() => _edit = !_edit);
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(widget.entry.mood, style: const TextStyle(fontSize: 32)),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.entry.date, style: const TextStyle(color: Colors.grey)),
                    Text(widget.entry.type, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (widget.entry.bookTitle != null)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(color: Colors.blue.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                child: Text(
                  "Reference: ${widget.entry.bookTitle}",
                  style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blue, fontSize: 13),
                ),
              ),
            const SizedBox(height: 20),
            Expanded(
              child: TextField(
                controller: _ctrl,
                enabled: _edit,
                maxLines: null,
                decoration: const InputDecoration(border: InputBorder.none),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class GoalPage extends StatefulWidget {
  const GoalPage({super.key});
  @override
  State<GoalPage> createState() => _GoalPageState();
}

class _GoalPageState extends State<GoalPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _startTutorial());
  }

  void _startTutorial() {
    final p = context.read<LibraryProvider>();
    if (!p.shouldShowTutorial("goal")) return;

    List<TargetFocus> targets = [
      TargetFocus(
        identify: "goalSlider",
        keyTarget: TutorialKeys.goalSlider,
        contents: [
          TargetContent(
            align: ContentAlign.top,
            builder: (context, controller) => LibroTutorials.content(context,
              "Set High Targets", 
              "Stay motivated by setting an annual reading goal. Use this slider to adjust how many books you want to read this year.",
              controller,
            ),
          ),
        ],
      ),
    ];

    LibroTutorials.show(context, targets, onComplete: p.completeTutorial, key: "goal");
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<LibraryProvider>();
    final count = p.returnedBooksCount;
    final goal = p.currentUser?.readingGoal ?? 5;
    final colorScheme = Theme.of(context).colorScheme;
    final progress = goal > 0 ? (count / goal).clamp(0.0, 1.0) : 0.0;

    return Scaffold(
      appBar: AppBar(title: const Text("Reading Goals"), elevation: 0),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // Progress Hero
            Container(
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [colorScheme.primary.withOpacity(0.05), colorScheme.secondary.withOpacity(0.05)]),
                borderRadius: BorderRadius.circular(32),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 220,
                    height: 220,
                    child: CircularProgressIndicator(
                      value: progress,
                      strokeWidth: 20,
                      strokeCap: StrokeCap.round,
                      backgroundColor: Colors.grey.withOpacity(0.1),
                      valueColor: AlwaysStoppedAnimation<Color>(colorScheme.primary),
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text("$count", style: TextStyle(fontSize: 48, fontWeight: FontWeight.w900, color: colorScheme.primary)),
                      Text("Books Read", style: TextStyle(color: Colors.grey.shade600, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(color: colorScheme.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
                        child: Text("${(progress * 100).toInt()}% Done", style: TextStyle(color: colorScheme.primary, fontSize: 12, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 40),
            
            // Goal Setting Section
            _goalCard("Set Your Goal", [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Annual Target", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  Text("$goal Books", style: TextStyle(color: colorScheme.primary, fontWeight: FontWeight.w800, fontSize: 18)),
                ],
              ),
              const SizedBox(height: 20),
              Slider(
                key: TutorialKeys.goalSlider,
                value: goal.toDouble(),
                min: 1,
                max: 50,
                divisions: 49,
                label: "$goal",
                onChanged: (v) => p.setReadingGoal(v.toInt()),
              ),
              const Center(child: Text("Slide to adjust your objective for 2024", style: TextStyle(fontSize: 12, color: Colors.grey))),
            ]),
            
            const SizedBox(height: 24),
            
            // Milestones Section
            _goalCard("Milestones", [
              _milestoneItem("Amateur", "Read 1 book", count >= 1, Icons.emoji_events_outlined, Colors.brown),
              _milestoneItem("Bookworm", "Read 5 books", count >= 5, Icons.auto_stories_rounded, Colors.blueGrey),
              _milestoneItem("Bibliophile", "Read 10 books", count >= 10, Icons.auto_awesome_rounded, Colors.amber),
              _milestoneItem("Sage Learner", "Read 20 books", count >= 20, Icons.psychology_rounded, Color(0xFF1E3A8A)),
            ]),
          ],
        ),
      ),
    );
  }

  Widget _goalCard(String title, List<Widget> children) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), border: Border.all(color: Colors.grey.shade100)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
          const SizedBox(height: 20),
          ...children,
        ],
      ),
    );
  }

  Widget _milestoneItem(String name, String req, bool achieved, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: achieved ? color.withOpacity(0.1) : Colors.grey.shade50, borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: achieved ? color : Colors.grey.shade300, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: TextStyle(fontWeight: FontWeight.bold, color: achieved ? null : Colors.grey)),
                Text(req, style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
              ],
            ),
          ),
          if (achieved) const Icon(Icons.check_circle_rounded, color: Colors.green, size: 20)
          else const Icon(Icons.lock_outline_rounded, color: Colors.grey, size: 20),
        ],
      ),
    );
  }
}



Widget _helpStep({
  required int step,
  required IconData icon,
  required String title,
  required String description,
}) {
  return Card(
    elevation: 3,
    margin: const EdgeInsets.only(bottom: 15),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: Colors.blue.shade100,
            child: Text(
              step.toString(),
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(icon, color: Colors.blue),
                    const SizedBox(width: 6),
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(description),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

class TutorialPage extends StatefulWidget {
  const TutorialPage({super.key});
  @override
  State<TutorialPage> createState() => _TutorialPageState();
}

class _TutorialPageState extends State<TutorialPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _startTutorial());
  }

  void _startTutorial() {
    final p = context.read<LibraryProvider>();
    if (!p.shouldShowTutorial("help")) return;

    List<TargetFocus> targets = [
      TargetFocus(
        identify: "helpTabs",
        keyTarget: TutorialKeys.helpTabs,
        shape: ShapeLightFocus.RRect,
        radius: 12,
        contents: [
          TargetContent(
            align: ContentAlign.bottom,
            builder: (context, controller) => LibroTutorials.content(context,
              "Detailed Guides", 
              "Need more help? Explore these tabs for step-by-step instructions on Library features, Journaling, and more.",
              controller,
            ),
          ),
        ],
      ),
    ];

    LibroTutorials.show(context, targets, onComplete: p.completeTutorial, key: "help");
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("App Tutorial"),
          bottom: TabBar(
            key: TutorialKeys.helpTabs,
            isScrollable: true,
            tabs: [
              Tab(icon: Icon(Icons.library_books_rounded), text: "Library"),
              Tab(icon: Icon(Icons.edit_note_rounded), text: "Journal"),
              Tab(icon: Icon(Icons.auto_graph_rounded), text: "Goals"),
              Tab(icon: Icon(Icons.person_outline_rounded), text: "Account"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildTabContent([
              _helpStep(step: 1, icon: Icons.search_rounded, title: "Find Your Next Read", description: "Use the search bar on Top or tap on genre chips to filter books by category."),
              _helpStep(step: 2, icon: Icons.bookmark_added_rounded, title: "Reserve physical book", description: "Tap 'Reserve' on any book. It will be held at the counter for 48 hours."),
              _helpStep(step: 3, icon: Icons.qr_code_scanner_rounded, title: "Pickup at Library", description: "Go to 'My Books', tap 'Current' and show the QR code to our staff."),
            ]),
            _buildTabContent([
              _helpStep(step: 1, icon: Icons.menu_book_rounded, title: "Read Online", description: "Tap 'Read Now' to access digital versions of books (Premium members get unlimited access)."),
              _helpStep(step: 2, icon: Icons.add_comment_rounded, title: "Quick Journaling", description: "While reading, tap the 3-dot menu to add a thought, quote, or review."),
              _helpStep(step: 3, icon: Icons.sentiment_satisfied_alt_rounded, title: "Track Your Mood", description: "Every entry can be tagged with a mood emoji and category for better organization."),
            ]),
            _buildTabContent([
              _helpStep(step: 1, icon: Icons.track_changes_rounded, title: "Set Your Target", description: "Go to Reading Goals and use the slider to set your annual book target."),
              _helpStep(step: 2, icon: Icons.ads_click_rounded, title: "Unlock Milestones", description: "Read more books to earn badges from 'Amateur' up to 'Sage Learner'."),
              _helpStep(step: 3, icon: Icons.history_rounded, title: "View History", description: "Track your progress over time with the monthly completion chart."),
            ]),
            _buildTabContent([
              _helpStep(step: 1, icon: Icons.card_membership_rounded, title: "Manage Plans", description: "Upgrade to Gold for premium perks or downgrade anytime with just a tap."),
              _helpStep(step: 2, icon: Icons.volunteer_activism_rounded, title: "Donate Books", description: "Have old books? Use the 'Donate' feature to contribute to our community library."),
              _helpStep(step: 3, icon: Icons.settings_rounded, title: "Personalize", description: "Toggle Dark Mode, set your birthdate with the picker, or change languages in Settings."),
            ]),
          ],
        ),
      ),
    );
  }

  Widget _buildTabContent(List<Widget> steps) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        ...steps,
        const SizedBox(height: 20),
        Center(
          child: TextButton.icon(
            onPressed: () {}, 
            icon: const Icon(Icons.info_outline_rounded, size: 18),
            label: const Text("Still need help? Contact Support"),
          ),
        ),
      ],
    );
  }
}

class MyBooksScreen extends StatefulWidget {
  const MyBooksScreen({super.key});
  @override
  State<MyBooksScreen> createState() => _MyBooksScreenState();
}

class _MyBooksScreenState extends State<MyBooksScreen> {
  @override
  void initState() {
    super.initState();
    // Tutorial logic moved to MainWrapper
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<LibraryProvider>();
    final history = p.history.reversed.toList();
    final colorScheme = Theme.of(context).colorScheme;

    Map<String, List<Transaction>> grouped = {};
    for (var tx in history) {
      String date = DateFormat('MMMM yyyy').format(tx.borrowDate);
      grouped.putIfAbsent(date, () => []).add(tx);
    }
    List<String> sortedDates = grouped.keys.toList();

    return history.isEmpty
        ? Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.auto_stories_outlined, size: 80, color: Colors.grey.shade300),
                const SizedBox(height: 16),
                Text("No activities yet", style: TextStyle(color: Colors.grey.shade500, fontSize: 18, fontWeight: FontWeight.w500)),
                Text("Your borrowed books will appear here.", style: TextStyle(color: Colors.grey.shade400, fontSize: 14)),
              ],
            ),
          )
        : ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            itemCount: sortedDates.length,
            itemBuilder: (ctx, i) {
              String date = sortedDates[i];
              List<Transaction> txs = grouped[date]!;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 4, bottom: 16, top: 12),
                    child: Text(date, style: const TextStyle(fontWeight: FontWeight.w800, color: Colors.grey, fontSize: 13, letterSpacing: 1)),
                  ),
                  ...txs.map((tx) {
                    final b = p._allBooks.firstWhere((bk) => bk.id == tx.bookId);
                    return Container(
                      key: (i == 0 && tx == txs.first) ? TutorialKeys.historyItem : null,
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: colorScheme.surface,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 4))],
                        border: Border.all(color: Colors.grey.withOpacity(0.1)),
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.all(12),
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(b.imagePath, width: 60, height: 80, fit: BoxFit.cover),
                        ),
                        title: Text(b.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 4),
                            _statusBadge(tx.status, colorScheme),
                          ],
                        ),
                        trailing: const Icon(Icons.chevron_right_rounded, color: Colors.grey),
                        onTap: () => Navigator.push(ctx, MaterialPageRoute(builder: (_) => BookDetailPage(book: b, transaction: tx))),
                      ),
                    );
                  }),
                ],
              );
            },
          );
  }

  Widget _statusBadge(String status, ColorScheme colorScheme) {
    Color color;
    switch (status) {
      case "Pending Pickup": color = Colors.orange; break;
      case "In Hand": color = colorScheme.primary; break;
      case "Returned": color = Colors.green; break;
      default: color = Colors.grey;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
      child: Text(status, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.bold)),
    );
  }
}

class DonatePage extends StatefulWidget {
  const DonatePage({super.key});
  @override
  State<DonatePage> createState() => _DonatePageState();
}

class _DonatePageState extends State<DonatePage> {
  final _t = TextEditingController(), _a = TextEditingController();
  String _dropOff = "Central Library 🏛️";
  bool _photoTaken = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _startTutorial());
  }

  void _startTutorial() {
    final p = context.read<LibraryProvider>();
    if (!p.shouldShowTutorial("donate")) return;

    List<TargetFocus> targets = [
      TargetFocus(
        identify: "donateButton",
        keyTarget: TutorialKeys.donateButton,
        shape: ShapeLightFocus.Circle,
        contents: [
          TargetContent(
            align: ContentAlign.top,
            builder: (context, controller) => LibroTutorials.content(context,
              "Give Back", 
              "Share the joy of reading! Fill in the book details, snap a photo, and submit your donation. Every book counts.",
              controller,
            ),
          ),
        ],
      ),
    ];

    LibroTutorials.show(context, targets, onComplete: p.completeTutorial, key: "donate");
  }
  
  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text("Donate a Book")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: colorScheme.primaryContainer.withOpacity(0.3), borderRadius: BorderRadius.circular(20)),
              child: Row(
                children: [
                  Icon(Icons.volunteer_activism_rounded, color: colorScheme.primary, size: 40),
                  const SizedBox(width: 16),
                  const Expanded(child: Text("Your donation helps grow our community collection. Thank you for your generosity!", style: TextStyle(fontWeight: FontWeight.w500))),
                ],
              ),
            ),
            const SizedBox(height: 32),
            _buildSection("1. Book Details", [
              TextField(controller: _t, decoration: const InputDecoration(labelText: "Book Title", prefixIcon: Icon(Icons.title_rounded))),
              const SizedBox(height: 16),
              TextField(controller: _a, decoration: const InputDecoration(labelText: "Author Name", prefixIcon: Icon(Icons.person_outline_rounded))),
            ]),
            const SizedBox(height: 24),
            _buildSection("2. Drop-off Point", [
              DropdownButtonFormField<String>(
                value: _dropOff,
                decoration: const InputDecoration(labelText: "Select Library Branch"),
                items: ["Central Library 🏛️", "Tech Hub 💻", "North Branch 🌲"].map((loc) => DropdownMenuItem(value: loc, child: Text(loc))).toList(),
                onChanged: (v) => setState(() => _dropOff = v!),
              ),
            ]),
            const SizedBox(height: 24),
            _buildSection("3. Verification", [
              GestureDetector(
                onTap: () => setState(() => _photoTaken = true),
                child: Container(
                  height: 150,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: _photoTaken ? Colors.green : Colors.grey.shade300, style: BorderStyle.solid),
                  ),
                  child: _photoTaken
                    ? const Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.check_circle_rounded, color: Colors.green, size: 40), Text("Photo Captured", style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold))])
                    : const Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.camera_alt_rounded, color: Colors.grey, size: 40), Text("Capture Book Photo", style: TextStyle(color: Colors.grey))]),
                ),
              ),
            ]),
            const SizedBox(height: 40),
            ElevatedButton(
              key: TutorialKeys.donateButton,
              style: ElevatedButton.styleFrom(backgroundColor: colorScheme.primary, foregroundColor: Colors.white, minimumSize: const Size(double.infinity, 56)),
              onPressed: () {
                if (_t.text.isEmpty || !_photoTaken) {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Please fill all details and take a photo")));
                  return;
                }
                context.read<LibraryProvider>().incrementDonation();
                showDialog(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                    title: const Text("Success!"),
                    content: const Text("Thank you for your donation. You can now drop the book at your selected branch."),
                    actions: [
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pop(ctx);
                          Navigator.pop(context);
                        },
                        child: const Text("Great!"),
                      ),
                    ],
                  ),
                );
              },
              child: const Text("Submit Donation", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, letterSpacing: 0.5)),
        const SizedBox(height: 12),
        ...children,
      ],
    );
  }
}

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});
  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  late TextEditingController _n, _e, _ph, _p, _dob;
  late String _g, _f, _pic;
  bool edit = false;

  @override
  void initState() {
    super.initState();
    final u = context.read<LibraryProvider>().currentUser!;
    _n = TextEditingController(text: u.name);
    _e = TextEditingController(text: u.email);
    _ph = TextEditingController(text: u.phone);
    _p = TextEditingController(text: u.password);
    _dob = TextEditingController(text: u.dob);
    _g = u.gender;
    _f = u.favGenre;
    _pic = u.profilePic;
    WidgetsBinding.instance.addPostFrameCallback((_) => _startTutorial());
  }

  void _startTutorial() {
    final p = context.read<LibraryProvider>();
    if (!p.shouldShowTutorial("profile")) return;

    List<TargetFocus> targets = [
      TargetFocus(
        identify: "profileEdit",
        keyTarget: TutorialKeys.profileEdit,
        shape: ShapeLightFocus.Circle,
        contents: [
          TargetContent(
            align: ContentAlign.bottom,
            builder: (context, controller) => LibroTutorials.content(context,
              "Update Your Profile", 
              "Keep your account up to date. Tap 'Edit' to change your profile picture, name, or other personal details.",
              controller,
            ),
          ),
        ],
      ),
    ];

    LibroTutorials.show(context, targets, onComplete: p.completeTutorial, key: "profile");
  }

  @override
  Widget build(BuildContext context) {
    final p = context.read<LibraryProvider>();
    final colorScheme = Theme.of(context).colorScheme;
    
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Profile"),
        actions: [
          TextButton.icon(
            key: TutorialKeys.profileEdit,
            icon: Icon(edit ? Icons.check_circle_outline : Icons.edit_outlined),
            label: Text(edit ? "Save" : "Edit"),
            onPressed: () {
              if (edit) {
                p.updateProfile(_n.text,_e.text,_ph.text,_g,_p.text,_pic,_f,_dob.text);
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Profile updated!")));
              }
              setState(() => edit = !edit);
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // Header
            Center(
              child: Stack(
                alignment: Alignment.bottomRight,
                children: [
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: colorScheme.primary, width: 2)),
                    child: CircleAvatar(radius: 60, backgroundColor: colorScheme.primaryContainer, child: Text(_pic, style: const TextStyle(fontSize: 50))),
                  ),
                  if (edit)
                    GestureDetector(
                      onTap: () => setState(() => _pic = _pic == "👤" ? "👨‍🎓" : "👤"),
                      child: CircleAvatar(radius: 18, backgroundColor: colorScheme.primary, child: const Icon(Icons.refresh_rounded, size: 20, color: Colors.white)),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text(_n.text, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
            Text(_e.text, style: TextStyle(color: Colors.grey.shade600)),
            const SizedBox(height: 24),
            
            _profileStat(p),
            const SizedBox(height: 32),
            
            _buildInfoSection("Account Details", [
              _profileField("Full Name", _n, Icons.person_outline_rounded, edit),
              _profileField("Email Address", _e, Icons.email_outlined, edit),
              _profileField("Phone Number", _ph, Icons.phone_outlined, edit),
              GestureDetector(
                onTap: edit ? () async {
                  final d = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(1900),
                    lastDate: DateTime.now(),
                  );
                  if (d != null) {
                    setState(() => _dob.text = DateFormat('dd MMM yyyy').format(d));
                  }
                } : null,
                child: AbsorbPointer(
                  child: _profileField("Date of Birth", _dob, Icons.cake_outlined, edit),
                ),
              ),
            ]),
            const SizedBox(height: 24),
            
            _buildInfoSection("Preferences", [
              _profileDropdown("Gender", _g, ["Male", "Female", "Other"], Icons.wc_rounded, edit, (v) => setState(() => _g = v!)),
              _profileDropdown("Favorite Genre", _f, ["Fiction", "Tech", "Business", "History", "Sports"], Icons.collections_bookmark_outlined, edit, (v) => setState(() => _f = v!)),
            ]),
          ],
        ),
      ),
    );
  }

  Widget _profileStat(LibraryProvider p) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.grey.shade50, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.grey.shade200)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _statItem("Donations", "${p.currentUser?.donatedCount ?? 0}", Icons.volunteer_activism_rounded),
          VerticalDivider(color: Colors.grey.shade300),
          _statItem("Member Since", "Jan 2024", Icons.calendar_today_rounded),
        ],
      ),
    );
  }

  Widget _statItem(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, size: 20, color: Colors.blueGrey),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        Text(label, style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
      ],
    );
  }

  Widget _buildInfoSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 12),
          child: Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ),
        ...children.expand((w) => [w, const SizedBox(height: 16)]).toList()..removeLast(),
      ],
    );
  }

  Widget _profileField(String label, TextEditingController ctrl, IconData icon, bool enabled) {
    return TextField(
      controller: ctrl,
      enabled: enabled,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, size: 20),
        filled: !enabled,
        fillColor: enabled ? null : Colors.grey.shade50,
      ),
    );
  }

  Widget _profileDropdown(String label, String value, List<String> items, IconData icon, bool enabled, Function(String?) onChanged) {
    return DropdownButtonFormField<String>(
      value: value,
      items: items.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
      onChanged: enabled ? onChanged : null,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, size: 20),
        filled: !enabled,
        fillColor: enabled ? null : Colors.grey.shade50,
      ),
    );
  }
}

class PlanPage extends StatefulWidget {
  const PlanPage({super.key});
  @override
  State<PlanPage> createState() => _PlanPageState();
}

class _PlanPageState extends State<PlanPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _startTutorial());
  }

  void _startTutorial() {
    final p = context.read<LibraryProvider>();
    if (!p.shouldShowTutorial("plan")) return;

    List<TargetFocus> targets = [
      TargetFocus(
        identify: "planCards",
        keyTarget: TutorialKeys.planCards,
        shape: ShapeLightFocus.RRect,
        radius: 24,
        contents: [
          TargetContent(
            align: ContentAlign.bottom,
            builder: (context, controller) => LibroTutorials.content(context,
              "Premium Experience", 
              "Choose the plan that fits you best. Gold members unlock premium books, unlimited reading, and exclusive features.",
              controller,
            ),
          ),
        ],
      ),
    ];

    LibroTutorials.show(context, targets, onComplete: p.completeTutorial, key: "plan");
  }

  void _confirmPlanChange(BuildContext context, LibraryProvider p, String planName, bool isUpgrade) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        title: Row(
          children: [
            Icon(isUpgrade ? Icons.auto_awesome : Icons.info_outline, color: isUpgrade ? Colors.amber : Colors.blue),
            const SizedBox(width: 12),
            Text(isUpgrade ? "Upgrade Plan" : "Downgrade Plan", style: const TextStyle(fontWeight: FontWeight.w900)),
          ],
        ),
        content: Text(
          isUpgrade 
            ? "You are about to upgrade to $planName. You'll get access to all premium features instantly. Confirm?" 
            : "Switching to $planName will remove your premium benefits. Are you sure you want to proceed?",
          style: const TextStyle(fontSize: 16),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text("Cancel", style: TextStyle(color: Colors.grey.shade600, fontWeight: FontWeight.bold)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: isUpgrade ? Colors.amber.shade700 : Colors.red.shade400,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              elevation: 0,
            ),
            onPressed: () {
              if (isUpgrade) {
                p.upgradeToPremium();
              } else {
                p.downgradeToBasic();
              }
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                behavior: SnackBarBehavior.floating,
                content: Text(isUpgrade ? "Welcome to $planName! ✨" : "Switched to $planName"),
              ));
              Navigator.pop(context);
            },
            child: Text(isUpgrade ? "Confirm Upgrade" : "Confirm Downgrade"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<LibraryProvider>();
    final colorScheme = Theme.of(context).colorScheme;
    final isPremium = p.currentUser?.isPremium ?? false;

    return Scaffold(
      appBar: AppBar(title: const Text("Membership Plans")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            _buildPlanCard(
              context,
              title: "Basic Library",
              price: "Free",
              description: "Essential access for casual readers.",
              features: ["Borrow up to 2 books", "Library access", "Digital Journal"],
              isActive: !isPremium,
              color: Colors.grey.shade400,
              onUpgrade: isPremium ? () => _confirmPlanChange(context, p, "Basic Library", false) : null,
              buttonText: "Downgrade to Basic",
            ),
            const SizedBox(height: 24),
            _buildPlanCard(
              context,
              title: "Libro Gold",
              price: "RM 12/mo",
              description: "For the ultimate reading experience.",
              features: [
                "Unlock all Premium Books",
                "Unlimited digital reading",
                "Early access to new arrivals",
                "Exclusive badges & profile flair",
                "Priority pickup service"
              ],
              isActive: isPremium,
              color: const Color(0xFFFFD700),
              isPremiumPlan: true,
              onUpgrade: !isPremium ? () => _confirmPlanChange(context, p, "Libro Gold", true) : null,
              buttonText: "Upgrade to Gold",
            ),
            const SizedBox(height: 40),
            Text("Cancel or change your plan anytime in settings.", style: TextStyle(color: Colors.grey.shade500, fontSize: 13)),
          ],
        ),
      ),
    );
  }

  Widget _buildPlanCard(BuildContext context, {
    required String title,
    required String price,
    required String description,
    required List<String> features,
    required bool isActive,
    required Color color,
    bool isPremiumPlan = false,
    VoidCallback? onUpgrade,
    String? buttonText,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isPremiumPlan ? color.withOpacity(0.05) : Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: isActive ? colorScheme.primary : color.withOpacity(0.3), width: isActive ? 2 : 1),
        boxShadow: isActive ? [BoxShadow(color: colorScheme.primary.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, 8))] : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: isPremiumPlan ? Colors.orange.shade800 : null)),
              if (isActive) Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4), decoration: BoxDecoration(color: colorScheme.primary, borderRadius: BorderRadius.circular(8)), child: const Text("CURRENT", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 10))),
            ],
          ),
          const SizedBox(height: 8),
          Text(price, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900, letterSpacing: -1)),
          const SizedBox(height: 4),
          Text(description, style: TextStyle(color: Colors.grey.shade600, fontSize: 14)),
          const SizedBox(height: 20),
          Divider(color: Colors.grey.shade200),
          const SizedBox(height: 20),
          ...features.map((f) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(children: [const Icon(Icons.check_circle_rounded, color: Colors.green, size: 18), const SizedBox(width: 10), Text(f, style: const TextStyle(fontWeight: FontWeight.w500))]),
          )),
          const SizedBox(height: 24),
          if (!isActive && onUpgrade != null)
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: isPremiumPlan ? colorScheme.primary : Colors.grey.shade800,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 56),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                elevation: 0,
              ),
              onPressed: onUpgrade,
              child: Text(buttonText ?? "Change Plan", style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
        ],
      ),
    );
  }
}

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});
  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  @override
  void initState() {
    super.initState();
    // Tutorial logic moved to MainWrapper
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<LibraryProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text("Settings")),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 20),
        children: [
          Container(key: TutorialKeys.settingsAppearance, child: _settingsSection("Appearance", [
            SwitchListTile(
              secondary: const Icon(Icons.dark_mode_outlined),
              title: const Text("Dark Mode", style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: const Text("Easier on the eyes in low light"),
              value: p.themeMode == ThemeMode.dark,
              onChanged: (v) => p.toggleTheme(v),
            ),
            SwitchListTile(
              secondary: const Icon(Icons.visibility_outlined),
              title: const Text("Colorblind Mode", style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: const Text("High contrast accessibility"),
              value: p.isColorBlindMode,
              onChanged: (v) => p.toggleColorBlind(v),
            ),
          ])),
          _settingsSection("Language & Region", [
            ListTile(
              leading: const Icon(Icons.language_rounded),
              title: const Text("App Language", style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(p.locale.languageCode == 'en' ? "English" : "Melayu"),
              trailing: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: p.locale.languageCode,
                  items: const [
                    DropdownMenuItem(value: 'en', child: Text("English")),
                    DropdownMenuItem(value: 'ms', child: Text("Melayu")),
                  ],
                  onChanged: (v) => p.changeLanguage(v!),
                ),
              ),
            ),
          ]),
          _settingsSection("Display Details", [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Font Size Scale", style: TextStyle(fontWeight: FontWeight.bold)),
                  Slider(
                    value: p.fontSizeScale,
                    min: 0.8,
                    max: 1.4,
                    divisions: 3,
                    label: p.fontSizeScale.toStringAsFixed(1),
                    onChanged: (v) => p.updateFontSize(v),
                  ),
                ],
              ),
            ),
          ]),
          _settingsSection("Account & Privacy", [
            _settingsTile(Icons.security_rounded, "Security", "Passcode and Biometrics", () {}),
          ]),
          const SizedBox(height: 48),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: TextButton(
              onPressed: () {},
              child: const Text("Log Out from All Devices", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
            ),
          ),
          Center(child: Text("Libro v2.0.4", style: TextStyle(color: Colors.grey.shade400, fontSize: 12))),
        ],
      ),
    );
  }

  Widget _settingsSection(String title, List<Widget> tiles) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 12),
          child: Text(title.toUpperCase(), style: const TextStyle(fontWeight: FontWeight.w800, color: Colors.grey, fontSize: 11, letterSpacing: 1.5)),
        ),
        ...tiles,
      ],
    );
  }

  Widget _settingsTile(IconData icon, String title, String subtitle, VoidCallback onTap) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 4),
      leading: Icon(icon, color: Colors.blueGrey, size: 24),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
      subtitle: Text(subtitle, style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
      trailing: const Icon(Icons.chevron_right_rounded, color: Colors.grey, size: 20),
      onTap: onTap,
    );
  }
}

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text("Contact Us")),
    body: const Center(child: Text("support@libro.com")),
  );
}
