import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';

void main() {
  runApp(const VocabularyApp());
}

class VocabularyApp extends StatelessWidget {
  const VocabularyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "বাংলা ভোকাবুলারি",
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        fontFamily: 'Roboto',
      ),
      home:  CategoryScreen(),
    );
  }
}

// ক্যাটাগরি স্ক্রিন (মূল পেজ)
// ক্যাটাগরি স্ক্রিন (মূল পেজ) - সম্পূর্ণ ফিক্সড ভার্সন
class CategoryScreen extends StatelessWidget {
  CategoryScreen({super.key});

  Future<bool> _onBackPressed(BuildContext context) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("বের হবে?", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22)),
        content: const Text("আপনি কি অ্যাপ থেকে বের হতে চান?", style: TextStyle(fontSize: 16)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text("না", style: TextStyle(fontSize: 18)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text("হ্যাঁ", style: TextStyle(color: Colors.white, fontSize: 18)),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  // এখানে Color গুলোকে const করা হয়েছে + List কে const করা হয়েছে
  final List<Map<String, dynamic>> categories = const [
    {
      "name": "Daily Phrases",
      "icon": Icons.chat_bubble_rounded,
      "color": Color(0xFF6366F1),
      "gradient": [Color(0xFF6366F1), Color(0xFF8B5CF6)],
    },
    {
      "name": "Phrasal Verbs",
      "icon": Icons.auto_stories_rounded,
      "color": Color(0xFFEC4899),
      "gradient": [Color(0xFFEC4899), Color(0xFFF472B6)],
    },
    {
      "name": "Common Words",
      "icon": Icons.school_rounded,
      "color": Color(0xFF10B981),
      "gradient": [Color(0xFF10B981), Color(0xFF34D399)],
    },
    {
      "name": "Business English",
      "icon": Icons.business_center_rounded,
      "color": Color(0xFFF59E0B),
      "gradient": [Color(0xFFF59E0B), Color(0xFFFBBF24)],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, dynamic result) async {
        if (didPop) return;
        final shouldPop = await _onBackPressed(context);
        if (shouldPop && context.mounted) {
          SystemNavigator.pop();
        }
      },
      child: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Colors.deepPurpleAccent, Colors.blueAccent],
            ),
          ),
          child: SafeArea(
            child: Column(
              children: [
                // Header
                const Padding(
                  padding: EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      Text(
                        "Vocabulary Learning",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1F2937),
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        "Choose a category to start learning",
                        style: TextStyle(fontSize: 16, color: Colors.white70),
                      ),
                    ],
                  ),
                ),

                // Category Grid
                Expanded(
                  child: GridView.builder(
                    padding: const EdgeInsets.all(16),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 1.0,
                    ),
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      final category = categories[index];
                      final List<Color> gradientColors = category["gradient"] as List<Color>;

                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => VocabularyDetailScreen(
                                categoryName: category["name"] as String,
                                color: category["color"] as Color,
                                gradient: gradientColors,
                              ),
                            ),
                          );
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: gradientColors,
                            ),
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: (category["color"] as Color).withOpacity(0.3),
                                blurRadius: 15,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                category["icon"] as IconData,
                                size: 60,
                                color: Colors.white,
                              ),
                              const SizedBox(height: 15),
                              Text(
                                category["name"] as String,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ভোকাবুলারি ডিটেইল স্ক্রিন
class VocabularyDetailScreen extends StatefulWidget {
  final String categoryName;
  final Color color;
  final List<Color> gradient;

  const VocabularyDetailScreen({
    super.key,
    required this.categoryName,
    required this.color,
    required this.gradient,
  });

  @override
  State<VocabularyDetailScreen> createState() => _VocabularyDetailScreenState();
}

class _VocabularyDetailScreenState extends State<VocabularyDetailScreen> {
  final FlutterTts flutterTts = FlutterTts();

  // শুধু একবার ডিক্লেয়ার করুন (দ্বিতীয়বার ডিলিট করুন)
  late List<Map<String, dynamic>> vocabularyList;

  @override
  void initState() {
    super.initState();
    _initTts();
    _loadVocabulary(); // ডেটা লোড হচ্ছে
  }

  Future<void> _initTts() async {
    await flutterTts.setLanguage("bn-BD"); // বা "en-US" রাখতে পারেন
    await flutterTts.setSpeechRate(0.5);
    await flutterTts.setVolume(1.0);
    await flutterTts.setPitch(1.0);
  }

  void _loadVocabulary() {
    switch (widget.categoryName) {
      case "Daily Phrases":
        vocabularyList = dailyPhrases;
        break;
      case "Phrasal Verbs":
        vocabularyList = phrasalVerbs;
        break;
      case "Common Words":
        vocabularyList = commonWords;
        break;
      case "Business English":
        vocabularyList = businessWords;
        break;
      default:
        vocabularyList = [];
    }
  }

  Future<void> speak(String text) async {
    try {
      await flutterTts.stop();
      await flutterTts.speak(text);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("ভয়েস চালু করতে সমস্যা হচ্ছে")),
        );
      }
    }
  }

  final List<Map<String, dynamic>> dailyPhrases= [
  {
  "phrase": "Take your time",
  "bangla_meaning": ["সময় নিয়ে করো", "তাড়াহুড়া করো না", "আরামে করো"],
  "synonyms": ["no hurry", "go easy", "relax"],
  "examples": [
  {"en": "Take your time, there’s no rush.", "bn": "তোমার সময় নিয়ে করো, কোনো তাড়া নেই।"},
  {"en": "Take your time while answering the questions.", "bn": "প্রশ্নগুলোর উত্তর দিতে সময় নাও।"},
  {"en": "You can take your time to decide.", "bn": "সিদ্ধান্ত নিতে তোমার সময় নিতে পারো।"}
  ]
  },
  {
  "phrase": "I’m on my way",
  "bangla_meaning": ["আমি রাস্তায় আছি", "আমি আসছি", "পথে আছি"],
  "synonyms": ["coming", "approaching", "heading"],
  "examples": [
  {"en": "I’m on my way to the office.", "bn": "আমি অফিসে যাওয়ার পথে আছি।"},
  {"en": "Wait a minute, I’m on my way.", "bn": "এক মিনিট অপেক্ষা করো, আমি আসছি।"},
  {"en": "I’m on my way home now.", "bn": "আমি এখন বাসায় ফেরার পথে।"}
  ]
  },
  {
  "phrase": "That’s a good idea",
  "bangla_meaning": ["এটা ভালো ধারণা", "ভালোই বলেছ", "সুন্দর প্রস্তাব"],
  "synonyms": ["smart idea", "nice thought", "good plan"],
  "examples": [
  {"en": "That’s a good idea, let’s do it.", "bn": "ভালো ধারণা, চল করি।"},
  {"en": "Going early is a good idea.", "bn": "আগে যাওয়া ভালো হবে।"},
  {"en": "It’s a good idea to save money.", "bn": "টাকা সঞ্চয় করা ভালো সিদ্ধান্ত।"}
  ]
  },
  {
  "phrase": "I appreciate it",
  "bangla_meaning": ["আমি কৃতজ্ঞ", "আমি মূল্য দেই", "ধন্যবাদ"],
  "synonyms": ["thank you", "grateful", "thanks a lot"],
  "examples": [
  {"en": "Thanks for your help, I appreciate it.", "bn": "তোমার সাহায্যের জন্য ধন্যবাদ, আমি কৃতজ্ঞ।"},
  {"en": "I appreciate your support.", "bn": "তোমার সহযোগিতার জন্য আমি কৃতজ্ঞ।"},
  {"en": "I really appreciate your effort.", "bn": "তোমার প্রচেষ্টা আমি সত্যিই মূল্য দেই।"}
  ]
  },
  {
  "phrase": "I’m not sure",
  "bangla_meaning": ["আমি নিশ্চিত নই", "ঠিক বুঝতে পারছি না", "সন্দিহান"],
  "synonyms": ["uncertain", "doubtful", "confused"],
  "examples": [
  {"en": "I’m not sure about the answer.", "bn": "উত্তরের বিষয়ে আমি নিশ্চিত নই।"},
  {"en": "I’m not sure if he will come.", "bn": "সে আসবে কি না নিশ্চিত নই।"},
  {"en": "I’m not sure about the time.", "bn": "সময়টা নিশ্চিত নই।"}
  ]
  },
  {
  "phrase": "Sounds good",
  "bangla_meaning": ["ভালো শোনাচ্ছে", "ঠিক আছে", "মন্দ না"],
  "synonyms": ["nice", "perfect", "great"],
  "examples": [
  {"en": "Dinner at 8? Sounds good.", "bn": "রাত ৮টায় ডিনার? ভালো শোনাচ্ছে।"},
  {"en": "Your plan sounds good.", "bn": "তোমার পরিকল্পনা ভালো শোনালো।"},
  {"en": "Sounds good to me.", "bn": "আমার কাছে ভালোই শোনাচ্ছে।"}
  ]
  },
  {
  "phrase": "No problem",
  "bangla_meaning": ["সমস্যা নেই", "ঠিক আছে", "চিন্তা নেই"],
  "synonyms": ["it’s okay", "alright", "don’t worry"],
  "examples": [
  {"en": "No problem, I can handle it.", "bn": "কোনো সমস্যা নেই, আমি সামলে নেব।"},
  {"en": "No problem, take your time.", "bn": "সমস্যা নেই, সময় নিয়ে করো।"},
  {"en": "No problem, I will do it.", "bn": "সমস্যা নেই, আমি করব।"}
  ]
  },
  {
  "phrase": "Let me think",
  "bangla_meaning": ["একটু ভাবতে দাও", "মাথায় আনতে দাও", "চিন্তা করছি"],
  "synonyms": ["hold on", "give me time", "thinking"],
  "examples": [
  {"en": "Let me think about your offer.", "bn": "তোমার প্রস্তাবটা একটু ভাবতে দাও।"},
  {"en": "Let me think before I answer.", "bn": "উত্তর দেওয়ার আগে একটু ভাবতে দাও।"},
  {"en": "Let me think for a moment.", "bn": "একটু ভাবি।"}
  ]
  },
  {
  "phrase": "I don’t mind",
  "bangla_meaning": ["আমার আপত্তি নেই", "ঠিক আছে", "কোনো সমস্যা নেই"],
  "synonyms": ["no objection", "fine with me", "okay"],
  "examples": [
  {"en": "I don’t mind helping you.", "bn": "তোমাকে সাহায্য করতে আমার আপত্তি নেই।"},
  {"en": "Sit here if you want, I don’t mind.", "bn": "চাইলে এখানে বসো, আমার আপত্তি নেই।"},
  {"en": "I don’t mind waiting.", "bn": "অপেক্ষা করতে আমার সমস্যা নেই।"}
  ]
  },
  {
  "phrase": "Keep it up",
  "bangla_meaning": ["চালিয়ে যাও", "ভালো কাজ করে যাও", "উৎসাহ হারিও না"],
  "synonyms": ["continue", "carry on", "go ahead"],
  "examples": [
  {"en": "You are doing well, keep it up.", "bn": "তুমি ভালো করছ, চালিয়ে যাও।"},
  {"en": "Keep it up, your progress is great.", "bn": "চালিয়ে যাও, তোমার অগ্রগতি ভালো।"},
  {"en": "Keep it up and don’t stop practicing.", "bn": "চালিয়ে যাও, অনুশীলন বন্ধ করো না।"}
  ]
  },
  {
  "phrase": "I’m just kidding",
  "bangla_meaning": ["মজা করলাম", "সিরিয়াস নই", "ঠাট্টা করলাম"],
  "synonyms": ["joking", "kidding", "teasing"],
  "examples": [
  {"en": "Don’t take it seriously, I’m just kidding.", "bn": "সিরিয়াস নিও না, মজা করলাম।"},
  {"en": "I’m just kidding, don’t worry.", "bn": "মজা করলাম, চিন্তা করো না।"},
  {"en": "I’m just kidding with you.", "bn": "তোমার সাথে ঠাট্টা করলাম।"}
  ]
  },
  {
  "phrase": "Take care",
  "bangla_meaning": ["নিজের যত্ন নিও", "সাবধানে থাকো", "ভালো থেকো"],
  "synonyms": ["stay safe", "be careful", "look after yourself"],
  "examples": [
  {"en": "Take care on your way home.", "bn": "বাসায় ফেরার পথে সাবধানে থেকো।"},
  {"en": "Take care of yourself.", "bn": "নিজের যত্ন নিও।"},
  {"en": "Bye, take care!", "bn": "বাই, ভালো থেকো!"}
  ]
  },
  {
  "phrase": "I agree with you",
  "bangla_meaning": ["আমি তোমার সঙ্গে একমত", "তোমার কথাটা ঠিক", "আমি সাপোর্ট করি"],
  "synonyms": ["same opinion", "you’re right", "accepted"],
  "examples": [
  {"en": "Yes, I agree with you.", "bn": "হ্যাঁ, তোমার সাথে একমত।"},
  {"en": "I agree with your point.", "bn": "তোমার কথাটা ঠিক।"},
  {"en": "I agree with your decision.", "bn": "তোমার সিদ্ধান্তের সাথে একমত।"}
  ]
  },
  {
  "phrase": "I’m ready",
  "bangla_meaning": ["আমি প্রস্তুত", "আমি তৈরি", "প্রস্তুতি নিয়েছি"],
  "synonyms": ["prepared", "set", "done"],
  "examples": [
  {"en": "I’m ready to go.", "bn": "আমি যেতে প্রস্তুত।"},
  {"en": "I’m ready for the test.", "bn": "পরীক্ষার জন্য প্রস্তুত।"},
  {"en": "I’m ready to start the work.", "bn": "কাজ শুরু করতে প্রস্তুত।"}
  ]
  },
  {
  "phrase": "That’s enough",
  "bangla_meaning": ["যথেষ্ট", "আর না", "বন্ধ কর"],
  "synonyms": ["stop", "sufficient", "no more"],
  "examples": [
  {"en": "That’s enough for today.", "bn": "আজকের জন্য এটাই যথেষ্ট।"},
  {"en": "That’s enough talking.", "bn": "আর কথা নয়।"},
  {"en": "That’s enough food for me.", "bn": "আমার জন্য এতটাই যথেষ্ট।"}
  ]
  },
  {
  "phrase": "Not really",
  "bangla_meaning": ["তেমন না", "পুরোপুরি না", "বিশেষ না"],
  "synonyms": ["not much", "not exactly", "somewhat"],
  "examples": [
  {"en": "Do you like it? — Not really.", "bn": "ভালো লেগেছে? — তেমন না।"},
  {"en": "Not really, I’m tired.", "bn": "তেমন না, আমি ক্লান্ত।"},
  {"en": "Not really, I didn’t enjoy it.", "bn": "তেমন না, ভালো লাগেনি।"}
  ]
  },
  {
  "phrase": "It depends",
  "bangla_meaning": ["পরিস্থিতির উপর নির্ভর করে", "নির্ভরশীল", "সব সময় একই নয়"],
  "synonyms": ["conditional", "maybe", "uncertain"],
  "examples": [
  {"en": "Will you go? — It depends.", "bn": "যাবে? — পরিস্থিতির উপর নির্ভর করে।"},
  {"en": "It depends on the weather.", "bn": "আবহাওয়ার উপর নির্ভর করে।"},
  {"en": "It depends on the time.", "bn": "সময়ের উপর নির্ভর করে।"}
  ]
  },
  {
  "phrase": "I don’t think so",
  "bangla_meaning": ["আমি তা মনে করি না", "আমার মতে না", "সম্ভবত না"],
  "synonyms": ["doubtful", "unlikely", "don’t believe"],
  "examples": [
  {"en": "Will he come? — I don’t think so.", "bn": "সে আসবে? — মনে হয় না।"},
  {"en": "I don’t think so, it’s risky.", "bn": "আমার মতে না, এটা ঝুঁকিপূর্ণ।"},
  {"en": "I don’t think so, maybe later.", "bn": "মনে হয় না, হয়তো পরে।"}
  ]
  },
  {
  "phrase": "That’s interesting",
  "bangla_meaning": ["এটা মজার", "আকর্ষণীয়", "দারুণ তথ্য"],
  "synonyms": ["fascinating", "engaging", "amusing"],
  "examples": [
  {"en": "That’s interesting, tell me more.", "bn": "মজার ব্যাপার, আরও বলো।"},
  {"en": "Your idea is interesting.", "bn": "তোমার ধারণা আকর্ষণীয়।"},
  {"en": "That story is interesting.", "bn": "গল্পটা মজার।"}
  ]
  },
  {
  "phrase": "Never mind",
  "bangla_meaning": ["কিছু না", "ভুলে যাও", "ভাবিও না"],
  "synonyms": ["forget it", "don’t worry", "ignore it"],
  "examples": [
  {"en": "Never mind, it’s okay.", "bn": "কিছু না, ঠিক আছে।"},
  {"en": "Never mind, I’ll do it.", "bn": "ভাবিও না, আমি করব।"},
  {"en": "Never mind, no need to worry.", "bn": "চিন্তা করো না, ভাবনা নেই।"}
  ]
  }
  ];
  final List<Map<String, dynamic>> phrasalVerbs = [
  {
  "phrase": "Pass down",
  "bangla_meaning": ["প্রজন্ম থেকে প্রজন্মে দেওয়া", "উত্তরাধিকার হিসেবে দেওয়া", "শিখিয়ে দেওয়া"],
  "synonyms": ["inherit", "transfer", "hand down"],
  "examples": [
  {"en": "The tradition was passed down through generations.", "bn": "ঐতিহ্য প্রজন্ম থেকে প্রজন্মে এসেছে।"},
  {"en": "This ring was passed down to me by my grandmother.", "bn": "আংটিটি আমার দাদী আমাকে দিয়েছেন।"},
  {"en": "Good manners should be passed down to children.", "bn": "ভালো আচরণ সন্তানদের শেখানো উচিত।"}
  ]
  },
  {
  "phrase": "Talk down to",
  "bangla_meaning": ["অপমানজনকভাবে কথা বলা", "ছোট করে বলা", "হেয় করে কথা বলা"],
  "synonyms": ["belittle", "disrespect", "look down on"],
  "examples": [
  {"en": "Don’t talk down to your team members.", "bn": "তোমার টিমের সদস্যদের হেয় করে কথা বলো না।"},
  {"en": "He talks down to others when he's angry.", "bn": "রেগে গেলে সে সবাইকে ছোট করে কথা বলে।"},
  {"en": "She felt bad because he talked down to her.", "bn": "সে খারাপ অনুভব করেছিল, কারণ তাকে হেয় করে কথা বলা হয়েছিল।"}
  ]
  },
  {
  "phrase": "Walk through",
  "bangla_meaning": ["ধাপে ধাপে বুঝিয়ে দেওয়া", "গাইড করা", "বিশদভাবে ব্যাখ্যা করা"],
  "synonyms": ["explain", "guide", "demonstrate"],
  "examples": [
  {"en": "Let me walk you through the process.", "bn": "আমি তোমাকে প্রক্রিয়াটি ধাপে ধাপে বুঝিয়ে দিই।"},
  {"en": "He walked us through the new software.", "bn": "সে আমাদের নতুন সফটওয়্যারটি বুঝিয়ে দিল।"},
  {"en": "The teacher walked the students through the lesson.", "bn": "শিক্ষক ছাত্রদের পুরো লেসনটি ব্যাখ্যা করলেন।"}
  ]
  },
  {
  "phrase": "Wake up",
  "bangla_meaning": ["ঘুম থেকে ওঠা", "সচেতন হওয়া", "জেগে ওঠা"],
  "synonyms": ["get up", "arise", "awaken"],
  "examples": [
  {"en": "I wake up early every day.", "bn": "আমি প্রতিদিন সকালে তাড়াতাড়ি উঠি।"},
  {"en": "He woke up late today.", "bn": "সে আজ দেরিতে উঠেছে।"},
  {"en": "Wake up, it’s time for school.", "bn": "ওঠো, স্কুলে যাওয়ার সময় হয়েছে।"}
  ]
  },
  {
  "phrase": "Run out of",
  "bangla_meaning": ["শেষ হয়ে যাওয়া", "ফুরিয়ে যাওয়া", "আর কিছু না থাকা"],
  "synonyms": ["exhaust", "finish", "use up"],
  "examples": [
  {"en": "We ran out of time.", "bn": "আমাদের সময় শেষ হয়ে গেছে।"},
  {"en": "They ran out of water.", "bn": "তাদের পানি ফুরিয়ে গেছে।"},
  {"en": "I ran out of money last week.", "bn": "গত সপ্তাহে আমার টাকা শেষ হয়ে গিয়েছিল।"}
  ]
  },
  {
  "phrase": "Carry on",
  "bangla_meaning": ["চালিয়ে যাওয়া", "অব্যাহত রাখা", "কাজ চালিয়ে যাওয়া"],
  "synonyms": ["continue", "proceed", "persist"],
  "examples": [
  {"en": "Please carry on with your work.", "bn": "দয়া করে তোমার কাজ চালিয়ে যাও।"},
  {"en": "He carried on despite difficulties.", "bn": "কষ্টের মাঝেও সে চালিয়ে যায়।"},
  {"en": "Let’s carry on our discussion.", "bn": "আমাদের আলোচনা চালিয়ে যাই।"}
  ]
  },
  {
  "phrase": "Point out",
  "bangla_meaning": ["নির্দেশ করা", "দেখিয়ে দেওয়া", "উল্লেখ করা"],
  "synonyms": ["indicate", "show", "mention"],
  "examples": [
  {"en": "He pointed out the mistake.", "bn": "সে ভুলটি দেখিয়ে দিল।"},
  {"en": "Let me point out the key issues.", "bn": "আমি মূল সমস্যাগুলো উল্লেখ করি।"},
  {"en": "She pointed out the correct answer.", "bn": "সে সঠিক উত্তরটি নির্দেশ করল।"}
  ]
  },
  {
  "phrase": "Bring up",
  "bangla_meaning": ["আলোচনা তোলা", "কোনো বিষয় সামনে আনা", "কথা বলা শুরু করা"],
  "synonyms": ["mention", "raise", "introduce"],
  "examples": [
  {"en": "He brought up a new idea.", "bn": "সে নতুন একটি ধারণা তুলল।"},
  {"en": "Don’t bring up old problems.", "bn": "পুরনো সমস্যা তুলো না।"},
  {"en": "She brought up an important point.", "bn": "সে একটি গুরুত্বপূর্ণ বিষয় তুলল।"}
  ]
  },
  {
  "phrase": "Look into",
  "bangla_meaning": ["তদন্ত করা", "খুঁজে দেখা", "পরীক্ষা করা"],
  "synonyms": ["investigate", "examine", "review"],
  "examples": [
  {"en": "We will look into the matter.", "bn": "আমরা বিষয়টি তদন্ত করব।"},
  {"en": "The company is looking into complaints.", "bn": "কোম্পানি অভিযোগগুলো খতিয়ে দেখছে।"},
  {"en": "He looked into the report carefully.", "bn": "সে রিপোর্টটি ভালোভাবে পরীক্ষা করল।"}
  ]
  },
  {
  "phrase": "Turn down",
  "bangla_meaning": ["প্রত্যাখ্যান করা", "না বলা", "অফার বাতিল করা"],
  "synonyms": ["reject", "decline", "refuse"],
  "examples": [
  {"en": "She turned down the job offer.", "bn": "সে চাকরির অফারটি প্রত্যাখ্যান করল।"},
  {"en": "They turned down my invitation.", "bn": "তারা আমার আমন্ত্রণ গ্রহণ করেনি।"},
  {"en": "He turned down the proposal politely.", "bn": "সে ভদ্রভাবে প্রস্তাবটি ফিরিয়ে দিল।"}
  ]
  },
  {
  "phrase": "Call off",
  "bangla_meaning": ["বাতিল করা", "থামিয়ে দেওয়া", "বন্ধ করে দেওয়া"],
  "synonyms": ["cancel", "stop", "discontinue"],
  "examples": [
  {"en": "They called off the meeting.", "bn": "তারা মিটিংটি বাতিল করল।"},
  {"en": "The event was called off due to rain.", "bn": "বৃষ্টির কারণে ইভেন্টটি বাতিল করা হয়েছে।"},
  {"en": "Call off the search immediately.", "bn": "অনুসন্ধান সঙ্গে সঙ্গে বন্ধ করো।"}
  ]
  },
  {
  "phrase": "Set up",
  "bangla_meaning": ["স্থাপন করা", "আয়োজন করা", "তৈরি করা"],
  "synonyms": ["establish", "arrange", "organize"],
  "examples": [
  {"en": "They set up a new office.", "bn": "তারা নতুন অফিস স্থাপন করেছে।"},
  {"en": "We need to set up a meeting.", "bn": "আমাদের একটি মিটিং আয়োজন করতে হবে।"},
  {"en": "The system was set up yesterday.", "bn": "সিস্টেমটি গতকাল সেট করা হয়েছে।"}
  ]
  },
  {
  "phrase": "Look after",
  "bangla_meaning": ["যত্ন নেওয়া", "দেখাশোনা করা", "দায়িত্ব নেওয়া"],
  "synonyms": ["take care of", "manage", "care for"],
  "examples": [
  {"en": "She looks after the children.", "bn": "সে বাচ্চাদের দেখাশোনা করে।"},
  {"en": "Look after your health.", "bn": "নিজের স্বাস্থ্যের যত্ন নাও।"},
  {"en": "He looks after the office.", "bn": "সে অফিসের দায়িত্ব নেয়।"}
  ]
  },
  {
  "phrase": "Bring back",
  "bangla_meaning": ["ফিরিয়ে আনা", "স্মরণ করানো", "পুনরুদ্ধার করা"],
  "synonyms": ["return", "restore", "recall"],
  "examples": [
  {"en": "This song brings back memories.", "bn": "গানটি স্মৃতি ফিরিয়ে আনে।"},
  {"en": "Bring back the book tomorrow.", "bn": "বইটি কাল ফিরিয়ে আনবে।"},
  {"en": "The company brought back an old design.", "bn": "কোম্পানি পুরনো ডিজাইনটি ফিরিয়ে এনেছে।"}
  ]
  },
  {
  "phrase": "Work out",
  "bangla_meaning": ["সমাধান করা", "ব্যায়াম করা", "ঠিক হয়ে যাওয়া"],
  "synonyms": ["solve", "exercise", "resolve"],
  "examples": [
  {"en": "We need to work out the problem.", "bn": "আমাদের সমস্যাটি সমাধান করতে হবে।"},
  {"en": "He works out every morning.", "bn": "সে প্রতিদিন সকালে ব্যায়াম করে।"},
  {"en": "Things will work out eventually.", "bn": "সবকিছু শেষে ঠিক হয়ে যাবে।"}
  ]
  },
  {
  "phrase": "Figure out",
  "bangla_meaning": ["বুঝে ফেলা", "বের করা", "সমাধান করা"],
  "synonyms": ["understand", "determine", "realize"],
  "examples": [
  {"en": "I can’t figure out the answer.", "bn": "আমি উত্তরটা বুঝতে পারছি না।"},
  {"en": "We need to figure out a plan.", "bn": "আমাদের একটি পরিকল্পনা বের করতে হবে।"},
  {"en": "She figured out the problem quickly.", "bn": "সে দ্রুত সমস্যাটা বুঝে ফেলল।"}
  ]
  },
  {
  "phrase": "Hold on",
  "bangla_meaning": ["অপেক্ষা করা", "থামো", "স্থির থাকা"],
  "synonyms": ["wait", "stay", "pause"],
  "examples": [
  {"en": "Hold on a moment.", "bn": "একটু অপেক্ষা করো।"},
  {"en": "Hold on, I’m coming.", "bn": "থামো, আমি আসছি।"},
  {"en": "Hold on to your dreams.", "bn": "তোমার স্বপ্ন ধরে রাখো।"}
  ]
  },
  {
  "phrase": "Back up",
  "bangla_meaning": ["সমর্থন করা", "ডেটা সেভ করা", "সাহায্য করা"],
  "synonyms": ["support", "assist", "save"],
  "examples": [
  {"en": "He backed me up during the meeting.", "bn": "মিটিংয়ে সে আমাকে সমর্থন করেছে।"},
  {"en": "Please back up your files.", "bn": "তোমার ফাইলগুলো ব্যাকআপ করে নাও।"},
  {"en": "I’ll back you up if needed.", "bn": "প্রয়োজন হলে আমি তোমাকে সাহায্য করব।"}
  ]
  },
  {
  "phrase": "Carry out",
  "bangla_meaning": ["সম্পন্ন করা", "বাস্তবায়ন করা", "কার্যকর করা"],
  "synonyms": ["perform", "execute", "implement"],
  "examples": [
  {"en": "They carried out the plan successfully.", "bn": "তারা পরিকল্পনাটি সফলভাবে বাস্তবায়ন করেছে।"},
  {"en": "The test was carried out properly.", "bn": "পরীক্ষাটি সঠিকভাবে সম্পন্ন হয়েছে।"},
  {"en": "He carried out his duties well.", "bn": "সে তার দায়িত্ব ভালোভাবে পালন করেছে।"}
  ]
  },
  {
  "phrase": "Get along",
  "bangla_meaning": ["ভালো সম্পর্ক রাখা", "মিলেমিশে থাকা", "বোঝাপড়া থাকা"],
  "synonyms": ["cooperate", "harmonize", "relate"],
  "examples": [
  {"en": "They get along very well.", "bn": "তারা খুব ভালোভাবে মিলেমিশে থাকে।"},
  {"en": "Do you get along with your colleagues?", "bn": "তুমি কি সহকর্মীদের সাথে ভালো থাকো?"},
  {"en": "Children usually get along easily.", "bn": "বাচ্চারা সাধারণত সহজেই মিলেমিশে থাকে।"}
  ]
  },
  ];
  final List<Map<String, dynamic>> commonWords = [
  {
  "phrase": "Essential",
  "bangla_meaning": ["অত্যাবশ্যক", "প্রয়োজনীয়", "অপরিহার্য"],
  "synonyms": ["necessary", "vital", "important"],
  "examples": [
  {"en": "Water is essential for life.", "bn": "জীবনের জন্য পানি অপরিহার্য।"},
  {"en": "It is essential to study regularly.", "bn": "নিয়মিত পড়া খুব প্রয়োজনীয়।"},
  {"en": "Good communication is essential.", "bn": "ভালো যোগাযোগ অত্যন্ত জরুরি।"}
  ]
  },
  {
  "phrase": "Maintain",
  "bangla_meaning": ["বজায় রাখা", "ঠিক রাখা", "রক্ষণাবেক্ষণ করা"],
  "synonyms": ["keep", "continue", "preserve"],
  "examples": [
  {"en": "Maintain a healthy lifestyle.", "bn": "স্বাস্থ্যকর জীবনযাপন বজায় রাখো।"},
  {"en": "We maintain the system daily.", "bn": "আমরা সিস্টেম প্রতিদিন রক্ষণাবেক্ষণ করি।"},
  {"en": "You must maintain discipline.", "bn": "তোমাকে শৃঙ্খলা বজায় রাখতে হবে।"}
  ]
  },
  {
  "phrase": "Improve",
  "bangla_meaning": ["উন্নতি করা", "ভালো করা", "বাড়ানো"],
  "synonyms": ["enhance", "develop", "upgrade"],
  "examples": [
  {"en": "You should improve your skills.", "bn": "তোমার দক্ষতা বাড়ানো উচিত।"},
  {"en": "His English has improved a lot.", "bn": "তার ইংরেজি অনেক উন্নতি করেছে।"},
  {"en": "Let’s improve our plan.", "bn": "চল আমাদের পরিকল্পনাটা উন্নত করি।"}
  ]
  },
  {
  "phrase": "Increase",
  "bangla_meaning": ["বাড়ানো", "বৃদ্ধি পাওয়া", "উন্নতি হওয়া"],
  "synonyms": ["rise", "grow", "boost"],
  "examples": [
  {"en": "Prices increased last month.", "bn": "গত মাসে দাম বেড়েছে।"},
  {"en": "We need to increase sales.", "bn": "আমাদের বিক্রি বাড়াতে হবে।"},
  {"en": "The number of students increased.", "bn": "ছাত্রসংখ্যা বেড়েছে।"}
  ]
  },
  {
  "phrase": "Reduce",
  "bangla_meaning": ["কমানো", "হ্রাস করা", "কমে যাওয়া"],
  "synonyms": ["decrease", "cut", "lower"],
  "examples": [
  {"en": "We must reduce waste.", "bn": "আমাদের অপচয় কমাতে হবে।"},
  {"en": "He reduced his expenses.", "bn": "সে খরচ কমিয়েছে।"},
  {"en": "Reduce the noise, please.", "bn": "শব্দ কমাও দয়া করে।"}
  ]
  },
  {
  "phrase": "Include",
  "bangla_meaning": ["অন্তর্ভুক্ত করা", "যোগ করা", "অংশ করা"],
  "synonyms": ["contain", "involve", "add"],
  "examples": [
  {"en": "The price includes tax.", "bn": "দামটিতে ট্যাক্স অন্তর্ভুক্ত।"},
  {"en": "The list includes 20 names.", "bn": "তালিকায় ২০টি নাম আছে।"},
  {"en": "Include me in the meeting.", "bn": "আমাকে মিটিংয়ে অন্তর্ভুক্ত করো।"}
  ]
  },
  {
  "phrase": "Avoid",
  "bangla_meaning": ["এড়ানো", "দূরে থাকা", "না করা"],
  "synonyms": ["escape", "prevent", "ignore"],
  "examples": [
  {"en": "Avoid junk food.", "bn": "জাঙ্ক ফুড এড়িয়ে চলো।"},
  {"en": "He avoids arguments.", "bn": "সে ঝগড়া এড়ায়।"},
  {"en": "Avoid making mistakes.", "bn": "ভুল করা এড়াও।"}
  ]
  },
  {
  "phrase": "Achieve",
  "bangla_meaning": ["অর্জন করা", "সফল হওয়া", "পাওয়া"],
  "synonyms": ["accomplish", "attain", "reach"],
  "examples": [
  {"en": "He achieved his goals.", "bn": "সে তার লক্ষ্য অর্জন করেছে।"},
  {"en": "You must work hard to achieve success.", "bn": "সফলতা অর্জনে কঠোর পরিশ্রম করা দরকার।"},
  {"en": "They achieved excellent results.", "bn": "তারা চমৎকার ফলাফল অর্জন করেছে।"}
  ]
  },
  {
  "phrase": "Provide",
  "bangla_meaning": ["প্রদান করা", "সরবরাহ করা", "দেওয়া"],
  "synonyms": ["supply", "give", "offer"],
  "examples": [
  {"en": "They provide quality service.", "bn": "তারা উচ্চমানের সেবা দেয়।"},
  {"en": "We provide training.", "bn": "আমরা প্রশিক্ষণ প্রদান করি।"},
  {"en": "He provided useful information.", "bn": "সে দরকারি তথ্য দিয়েছে।"}
  ]
  },
  {
  "phrase": "Support",
  "bangla_meaning": ["সহায়তা করা", "সমর্থন করা", "সাহায্য করা"],
  "synonyms": ["assist", "help", "back"],
  "examples": [
  {"en": "I support your decision.", "bn": "আমি তোমার সিদ্ধান্ত সমর্থন করি।"},
  {"en": "They supported us during the project.", "bn": "তারা প্রজেক্টে আমাদের সাহায্য করেছে।"},
  {"en": "Support each other.", "bn": "একে অপরকে সাহায্য করো।"}
  ]
  },
  {
  "phrase": "Confirm",
  "bangla_meaning": ["নিশ্চিত করা", "যাচাই করা", "প্রমাণ করা"],
  "synonyms": ["verify", "validate", "approve"],
  "examples": [
  {"en": "Please confirm your booking.", "bn": "দয়া করে বুকিং নিশ্চিত করুন।"},
  {"en": "He confirmed the schedule.", "bn": "সে সময়সূচি নিশ্চিত করল।"},
  {"en": "Can you confirm the details?", "bn": "আপনি কি বিস্তারিত নিশ্চিত করতে পারেন?"}
  ]
  },
  {
  "phrase": "Prepare",
  "bangla_meaning": ["প্রস্তুত হওয়া", "প্রস্তুত করা", "তৈরি করা"],
  "synonyms": ["ready", "arrange", "organize"],
  "examples": [
  {"en": "Prepare for the exam.", "bn": "পরীক্ষার জন্য প্রস্তুত হও।"},
  {"en": "We prepared everything.", "bn": "আমরা সব প্রস্তুত করেছি।"},
  {"en": "She is preparing lunch.", "bn": "সে দুপুরের খাবার তৈরি করছে।"}
  ]
  },
  {
  "phrase": "Suggest",
  "bangla_meaning": ["পরামর্শ দেওয়া", "প্রস্তাব করা", "সুপারিশ করা"],
  "synonyms": ["recommend", "advise", "propose"],
  "examples": [
  {"en": "I suggest you rest.", "bn": "আমি তোমাকে বিশ্রাম নিতে পরামর্শ দিচ্ছি।"},
  {"en": "Can you suggest a plan?", "bn": "তুমি কি কোনো পরিকল্পনা দিতে পারো?"},
  {"en": "She suggested a solution.", "bn": "সে একটি সমাধান প্রস্তাব করল।"}
  ]
  },
  {
  "phrase": "Communicate",
  "bangla_meaning": ["যোগাযোগ করা", "কথা বলা"," জানানো"],
  "synonyms": ["talk", "share", "express"],
  "examples": [
  {"en": "We communicate daily.", "bn": "আমরা প্রতিদিন যোগাযোগ করি।"},
  {"en": "He communicated the message clearly.", "bn": "সে বার্তাটি স্পষ্টভাবে জানিয়েছে।"},
  {"en": "Good leaders communicate well.", "bn": "ভালো নেতা ভালোভাবে যোগাযোগ করেন।"}
  ]
  },
  {
  "phrase": "Focus",
  "bangla_meaning": ["মনোযোগ দেওয়া", "লক্ষ্য রাখা", "কেন্দ্রীভূত হওয়া"],
  "synonyms": ["concentrate", "target", "emphasize"],
  "examples": [
  {"en": "Focus on your work.", "bn": "তোমার কাজে মনোযোগ দাও।"},
  {"en": "He focuses on improvement.", "bn": "সে উন্নতির দিকে মনোযোগ দেয়।"},
  {"en": "Focus on learning.", "bn": "শেখার দিকে মনোযোগ দাও।"}
  ]
  },
  {
  "phrase": "Create",
  "bangla_meaning": ["তৈরি করা", "সৃষ্টি করা", "বানানো"],
  "synonyms": ["build", "produce", "generate"],
  "examples": [
  {"en": "They created an app.", "bn": "তারা একটি অ্যাপ তৈরি করেছে।"},
  {"en": "Create a new account.", "bn": "নতুন অ্যাকাউন্ট তৈরি করো।"},
  {"en": "Creativity creates success.", "bn": "সৃজনশীলতা সফলতা তৈরি করে।"}
  ]
  },
  {
  "phrase": "Decide",
  "bangla_meaning": ["সিদ্ধান্ত নেওয়া", "ঠিক করা", "বেছে নেওয়া"],
  "synonyms": ["choose", "determine", "select"],
  "examples": [
  {"en": "Decide quickly.", "bn": "দ্রুত সিদ্ধান্ত নাও।"},
  {"en": "She decided to travel.", "bn": "সে ভ্রমণ করার সিদ্ধান্ত নিয়েছে।"},
  {"en": "We must decide the date.", "bn": "আমাদের তারিখ ঠিক করতে হবে।"}
  ]
  },
  {
  "phrase": "Recommend",
  "bangla_meaning": ["সুপারিশ করা", "পরামর্শ দেওয়া", "প্রস্তাব করা"],
  "synonyms": ["suggest", "advise", "endorse"],
  "examples": [
  {"en": "I recommend this book.", "bn": "আমি এই বই সুপারিশ করছি।"},
  {"en": "They recommended a doctor.", "bn": "তারা একজন ডাক্তার সুপারিশ করেছে।"},
  {"en": "Can you recommend a solution?", "bn": "তুমি কি কোনো সমাধান সুপারিশ করতে পারো?"}
  ]
  },
  {
  "phrase": "Organize",
  "bangla_meaning": ["সংগঠিত করা", "সাজানো", "ঠিক করা"],
  "synonyms": ["arrange", "manage", "systemize"],
  "examples": [
  {"en": "Organize your tasks.", "bn": "তোমার কাজগুলো সাজাও।"},
  {"en": "They organized a meeting.", "bn": "তারা একটি মিটিং আয়োজন করেছে।"},
  {"en": "The files are well organized.", "bn": "ফাইলগুলো ভালোভাবে সাজানো আছে।"}
  ]
  },
  {
  "phrase": "Participate",
  "bangla_meaning": ["অংশগ্রহণ করা", "যুক্ত হওয়া", "অংশ নেওয়া"],
  "synonyms": ["join", "engage", "take part"],
  "examples": [
  {"en": "She participated in the contest.", "bn": "সে প্রতিযোগিতায় অংশ নিয়েছে।"},
  {"en": "Everyone should participate.", "bn": "সবাই অংশগ্রহণ করা উচিত।"},
  {"en": "Students participated actively.", "bn": "শিক্ষার্থীরা সক্রিয়ভাবে অংশ নিয়েছে।"}
  ]
  },
  ];
  final List<Map<String, dynamic>> businessWords = [
  {
  "phrase": "Revenue",
  "bangla_meaning": ["আয়", "মোট উপার্জন", "ইনকাম"],
  "synonyms": ["income", "earnings", "sales"],
  "examples": [
  {"en": "The company’s revenue increased this year.", "bn": "কোম্পানির আয় এই বছর বেড়েছে।"},
  {"en": "We need to boost revenue.", "bn": "আমাদের আয় বাড়াতে হবে।"},
  {"en": "Revenue comes mainly from sales.", "bn": "আয় মূলত বিক্রি থেকে আসে।"}
  ]
  },
  {
  "phrase": "Strategy",
  "bangla_meaning": ["কৌশল", "পরিকল্পনা", "স্ট্র্যাটেজি"],
  "synonyms": ["plan", "approach", "tactic"],
  "examples": [
  {"en": "We need a strong business strategy.", "bn": "আমাদের শক্তিশালী ব্যবসায়িক কৌশল দরকার।"},
  {"en": "Their strategy worked perfectly.", "bn": "তাদের কৌশল পুরোপুরি কাজ করেছে।"},
  {"en": "Develop a long-term strategy.", "bn": "দীর্ঘমেয়াদী কৌশল তৈরি করো।"}
  ]
  },
  {
  "phrase": "Client",
  "bangla_meaning": ["গ্রাহক", "ক্লায়েন্ট", "ক্রেতা"],
  "synonyms": ["customer", "buyer", "consumer"],
  "examples": [
  {"en": "The client is very satisfied.", "bn": "ক্লায়েন্ট খুব সন্তুষ্ট।"},
  {"en": "We signed a new client today.", "bn": "আজ আমরা নতুন একজন ক্লায়েন্টের সাথে চুক্তি করেছি।"},
  {"en": "Client satisfaction is our priority.", "bn": "ক্লায়েন্ট সন্তুষ্টিই আমাদের অগ্রাধিকার।"}
  ]
  },
  {
  "phrase": "Deadline",
  "bangla_meaning": ["সময়সীমা", "শেষ তারিখ", "ডেডলাইন"],
  "synonyms": ["due date", "time limit", "cutoff"],
  "examples": [
  {"en": "The deadline is next Friday.", "bn": "সময়সীমা আগামী শুক্রবার।"},
  {"en": "We must meet the deadline.", "bn": "আমাদের সময়সীমা মেনে কাজ শেষ করতে হবে।"},
  {"en": "Missing deadlines is not acceptable.", "bn": "ডেডলাইন মিস করা কাম্য নয়।"}
  ]
  },
  {
  "phrase": "Proposal",
  "bangla_meaning": ["প্রস্তাব", "অফার", "প্রজেক্ট প্রস্তাব"],
  "synonyms": ["offer", "bid", "submission"],
  "examples": [
  {"en": "We submitted a strong proposal.", "bn": "আমরা একটি শক্তিশালী প্রস্তাব জমা দিয়েছি।"},
  {"en": "The client accepted our proposal.", "bn": "ক্লায়েন্ট আমাদের প্রস্তাব গ্রহণ করেছে।"},
  {"en": "Prepare a detailed proposal.", "bn": "বিস্তারিত প্রস্তাব তৈরি করো।"}
  ]
  },
  {
  "phrase": "Investment",
  "bangla_meaning": ["বিনিয়োগ", "পুঁজি", "টাকা লাগানো"],
  "synonyms": ["funding", "capital", "finance"],
  "examples": [
  {"en": "They made a huge investment.", "bn": "তারা বিশাল বিনিয়োগ করেছে।"},
  {"en": "Good investment brings high returns.", "bn": "ভালো বিনিয়োগ বেশি লাভ এনে দেয়।"},
  {"en": "We are looking for investors.", "bn": "আমরা বিনিয়োগকারী খুঁজছি।"}
  ]
  },
  {
  "phrase": "Target",
  "bangla_meaning": ["লক্ষ্য", "টার্গেট", "উদ্দেশ্য"],
  "synonyms": ["goal", "aim", "objective"],
  "examples": [
  {"en": "We achieved our sales target.", "bn": "আমরা বিক্রির লক্ষ্য পূরণ করেছি।"},
  {"en": "Set a realistic target.", "bn": "বাস্তবসম্মত লক্ষ্য নির্ধারণ করো।"},
  {"en": "The target for this month is 500 units.", "bn": "এই মাসের টার্গেট ৫০০ ইউনিট।"}
  ]
  },
  {
  "phrase": "Contract",
  "bangla_meaning": ["চুক্তি", "কন্ট্রাক্ট", "সমঝোতা"],
  "synonyms": ["agreement", "deal", "pact"],
  "examples": [
  {"en": "Both parties signed the contract.", "bn": "দুই পক্ষই চুক্তিতে সই করেছে।"},
  {"en": "The contract lasts for two years.", "bn": "চুক্তিটি দুই বছরের জন্য।"},
  {"en": "Read the contract carefully.", "bn": "চুক্তিটি মনোযোগ দিয়ে পড়ো।"}
  ]
  },
  {
  "phrase": "Productivity",
  "bangla_meaning": ["উৎপাদনশীলতা", "কাজের দক্ষতা", "প্রোডাক্টিভিটি"],
  "synonyms": ["efficiency", "output", "performance"],
  "examples": [
  {"en": "Productivity increased by 20%.", "bn": "উৎপাদনশীলতা ২০% বেড়েছে।"},
  {"en": "Improve your daily productivity.", "bn": "তোমার দৈনিক কাজের দক্ষতা বাড়াও।"},
  {"en": "Tools help increase productivity.", "bn": "টুলস উৎপাদনশীলতা বাড়াতে সাহায্য করে।"}
  ]
  },
  {
  "phrase": "Management",
  "bangla_meaning": ["ব্যবস্থাপনা", "ম্যানেজমেন্ট", "পরিচালনা"],
  "synonyms": ["administration", "leadership", "supervision"],
  "examples": [
  {"en": "Top management approved the plan.", "bn": "টপ ম্যানেজমেন্ট পরিকল্পনা অনুমোদন করেছে।"},
  {"en": "Good management is the key to success.", "bn": "ভালো ব্যবস্থাপনাই সাফল্যের চাবিকাঠি।"},
  {"en": "He joined the management team.", "bn": "সে ম্যানেজমেন্ট টিমে যোগ দিয়েছে।"}
  ]
  },
  {
  "phrase": "Negotiation",
  "bangla_meaning": ["আলোচনা", "দরকষাকষি", "নেগোশিয়েশন"],
  "synonyms": ["discussion", "bargaining", "talks"],
  "examples": [
  {"en": "The negotiation was successful.", "bn": "আলোচনাটি সফল হয়েছে।"},
  {"en": "We are in salary negotiation.", "bn": "আমরা বেতন নিয়ে আলোচনায় আছি।"},
  {"en": "Good negotiation skills are essential.", "bn": "ভালো আলোচনার দক্ষতা অত্যন্ত জরুরি।"}
  ]
  },
  {
  "phrase": "Budget",
  "bangla_meaning": ["বাজেট", "আর্থিক পরিকল্পনা", "খরচের হিসাব"],
  "synonyms": ["financial plan", "funds", "allocation"],
  "examples": [
  {"en": "We must stay within budget.", "bn": "আমাদের বাজেটের মধ্যে থাকতে হবে।"},
  {"en": "The marketing budget was increased.", "bn": "মার্কেটিং বাজেট বাড়ানো হয়েছে।"},
  {"en": "Prepare the annual budget.", "bn": "বার্ষিক বাজেট তৈরি করো।"}
  ]
  },
  {
  "phrase": "Partnership",
  "bangla_meaning": ["অংশীদারিত্ব", "সহযোগিতা", "পার্টনারশিপ"],
  "synonyms": ["collaboration", "alliance", "joint venture"],
  "examples": [
  {"en": "We formed a strong partnership.", "bn": "আমরা শক্তিশালী অংশীদারিত্ব গঠন করেছি।"},
  {"en": "Business partnership requires trust.", "bn": "ব্যবসায়িক অংশীদারিত্বের জন্য ভরসা দরকার।"},
  {"en": "They ended the partnership.", "bn": "তারা অংশীদারিত্ব শেষ করেছে।"}
  ]
  },
  {
  "phrase": "Marketing",
  "bangla_meaning": ["বিপণন", "মার্কেটিং", "প্রচার"],
  "synonyms": ["promotion", "advertising", "branding"],
  "examples": [
  {"en": "Digital marketing is very effective.", "bn": "ডিজিটাল মার্কেটিং খুব কার্যকর।"},
  {"en": "The marketing campaign was successful.", "bn": "মার্কেটিং ক্যাম্পেইন সফল হয়েছে।"},
  {"en": "We need a new marketing strategy.", "bn": "আমাদের নতুন মার্কেটিং কৌশল দরকার।"}
  ]
  },
  {
  "phrase": "Performance",
  "bangla_meaning": ["কর্মদক্ষতা", "পারফরম্যান্স", "কাজের ফল"],
  "synonyms": ["results", "output", "achievement"],
  "examples": [
  {"en": "His performance improved greatly.", "bn": "তার কর্মদক্ষতা অনেক বেড়েছে।"},
  {"en": "We review performance every quarter.", "bn": "আমরা প্রতি তিন মাসে পারফরম্যান্স রিভিউ করি।"},
  {"en": "Team performance was outstanding.", "bn": "টিমের পারফরম্যান্স অসাধারণ ছিল।"}
  ]
  },
  {
  "phrase": "Profit",
  "bangla_meaning": ["লাভ", "মুনাফা", "প্রফিট"],
  "synonyms": ["gain", "earnings", "return"],
  "examples": [
  {"en": "The company made huge profit.", "bn": "কোম্পানি বিশাল লাভ করেছে।"},
  {"en": "Profit increased by 30%.", "bn": "লাভ ৩০% বেড়েছে।"},
  {"en": "Our goal is to maximize profit.", "bn": "আমাদের লক্ষ্য লাভ সর্বোচ্চ করা।"}
  ]
  },
  {
  "phrase": "Feedback",
  "bangla_meaning": ["মতামত", "ফিডব্যাক", "প্রতিক্রিয়া"],
  "synonyms": ["response", "review", "comment"],
  "examples": [
  {"en": "We received positive feedback.", "bn": "আমরা ইতিবাচক ফিডব্যাক পেয়েছি।"},
  {"en": "Please give your honest feedback.", "bn": "দয়া করে সৎ মতামত দিন।"},
  {"en": "Customer feedback is very important.", "bn": "গ্রাহকের মতামত খুব গুরুত্বপূর্ণ।"}
  ]
  },
  {
  "phrase": "Resource",
  "bangla_meaning": ["সম্পদ", "রিসোর্স", "উপকরণ"],
  "synonyms": ["asset", "material", "means"],
  "examples": [
  {"en": "Human resource is the biggest asset.", "bn": "মানবসম্পদ সবচেয়ে বড় সম্পদ।"},
  {"en": "We need more resources.", "bn": "আমাদের আরও সম্পদ লাগবে।"},
  {"en": "Use resources wisely.", "bn": "সম্পদ বুদ্ধিমানের সাথে ব্যবহার করো।"}
  ]
  },
  {
  "phrase": "Growth",
  "bangla_meaning": ["উন্নতি", "বৃদ্ধি", "গ্রোথ"],
  "synonyms": ["expansion", "development", "progress"],
  "examples": [
  {"en": "The company experienced rapid growth.", "bn": "কোম্পানি দ্রুত উন্নতি করেছে।"},
  {"en": "We aim for 20% growth this year.", "bn": "এই বছর আমরা ২০% গ্রোথের লক্ষ্য রেখেছি।"},
  {"en": "Business growth requires planning.", "bn": "ব্যবসার উন্নতির জন্য পরিকল্পনা লাগে।"}
  ]
  },
  {
  "phrase": "Meeting",
  "bangla_meaning": ["মিটিং", "সভা", "বৈঠক"],
  "synonyms": ["conference", "discussion", "session"],
  "examples": [
  {"en": "We have a meeting at 10 AM.", "bn": "সকাল ১০টায় আমাদের মিটিং আছে।"},
  {"en": "The meeting was very productive.", "bn": "মিটিংটি খুব ফলপ্রসূ হয়েছে।"},
  {"en": "Cancel the afternoon meeting.", "bn": "বিকেলের মিটিং বাতিল করো।"}
  ]
  },
];
  @override
  Widget build(BuildContext context) {
    // ডেটা লোড না হলে লোডিং দেখাবে
    if (vocabularyList.isEmpty) {
      return Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [widget.gradient[0].withOpacity(0.1), Colors.white],
            ),
          ),
          child: const Center(
            child: CircularProgressIndicator(),
          ),
        ),
      );
    }

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [widget.gradient[0].withOpacity(0.1), Colors.white],
          ),
        ),
        child: CustomScrollView(
          slivers: [
            // App Bar
            SliverAppBar(
              expandedHeight: 120,
              floating: false,
              pinned: true,
              backgroundColor: widget.color,
              flexibleSpace: FlexibleSpaceBar(
                title: Text(
                  widget.categoryName,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
                centerTitle: true,
              ),
            ),

            // Vocabulary List
            SliverPadding(
              padding: const EdgeInsets.all(16),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                      (context, index) {
                    final vocab = vocabularyList[index];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: widget.color.withOpacity(0.1),
                            blurRadius: 15,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Header with phrase
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: widget.gradient,
                              ),
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(20),
                                topRight: Radius.circular(20),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "${index + 1}. ${vocab["phrase"]}",
                                        style: const TextStyle(
                                          fontSize: 24,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.volume_up_rounded, size: 32),
                                  color: Colors.white,
                                  onPressed: () => speak(vocab["phrase"] as String),
                                ),
                              ],
                            ),
                          ),

                          Padding(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // বাংলা অর্থ
                                const Text(
                                  "বাংলা অর্থ:",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF1F2937),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                ...(vocab["bangla_meaning"] as List).map((meaning) => Padding(
                                  padding: const EdgeInsets.only(left: 8, bottom: 4),
                                  child: Text(
                                    "• $meaning",
                                    style: TextStyle(
                                      fontSize: 15,
                                      color: Colors.grey.shade700,
                                    ),
                                  ),
                                )),

                                const SizedBox(height: 16),

                                // Synonyms
                                const Text(
                                  "Synonyms:",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF1F2937),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
                                  children: (vocab["synonyms"] as List).map((syn) => Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                    decoration: BoxDecoration(
                                      color: widget.color.withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(color: widget.color.withOpacity(0.3)),
                                    ),
                                    child: Text(
                                      syn as String,
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: widget.color,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  )).toList(),
                                ),

                                const SizedBox(height: 16),

                                // Examples
                                const Text(
                                  "Example Sentences:",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF1F2937),
                                  ),
                                ),
                                const SizedBox(height: 12),
                                ...(vocab["examples"] as List).asMap().entries.map((entry) {
                                  int i = entry.key;
                                  Map<String, String> ex = entry.value;
                                  return Container(
                                    margin: const EdgeInsets.only(bottom: 12),
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade50,
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(color: Colors.grey.shade200),
                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Expanded(
                                              child: Text(
                                                "${i + 1}. ${ex["en"]}",
                                                style: const TextStyle(
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.w500,
                                                  color: Color(0xFF1F2937),
                                                ),
                                              ),
                                            ),
                                            IconButton(
                                              icon: Icon(
                                                Icons.volume_up_rounded,
                                                size: 20,
                                                color: widget.color,
                                              ),
                                              onPressed: () => speak(ex["en"]!),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          "   ${ex["bn"]}",
                                          style: TextStyle(
                                            fontSize: 15,
                                            color: Colors.grey.shade700,
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                }).toList(),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                  childCount: vocabularyList.length,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    flutterTts.stop();
    super.dispose();
  }
}