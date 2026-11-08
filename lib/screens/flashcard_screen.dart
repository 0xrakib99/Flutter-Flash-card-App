
import 'package:flutter/material.dart';

class FlashcardScreen extends StatefulWidget {
  const FlashcardScreen({super.key});

  @override
  State<FlashcardScreen> createState() => _FlashcardScreenState();
}

class _FlashcardScreenState extends State<FlashcardScreen> {
  final Color primary = const Color(0xFF582493);
  final Color background = const Color(0xFF582493);
  final Color accent = const Color(0xFFFFA45B);

  int currentIndex = 0;
  bool isRevealed = false;

  final Set<String> favorites = {};
  final List<Map<String, String>> completed = [];

  final List<Map<String, String>> cards = [
    {'front': 'Cat', 'back': 'বিড়াল'},
    {'front': 'House', 'back': 'বাড়ি'},
    {'front': 'Flower', 'back': 'ফুল'},
    {'front': 'Apple', 'back': 'আপেল'},
    {'front': 'Book', 'back': 'বই'},
    {'front': 'Boy', 'back': 'ছেলে'},
    {'front': 'Girl', 'back': 'মেয়ে'},
    {'front': 'Man', 'back': 'পুরুষ'},
    {'front': 'Woman', 'back': 'নারী'},
    {'front': 'Child', 'back': 'শিশু'},
    {'front': 'Father', 'back': 'বাবা'},
    {'front': 'Mother', 'back': 'মা'},
    {'front': 'Brother', 'back': 'ভাই'},
    {'front': 'Sister', 'back': 'বোন'},
    {'front': 'Friend', 'back': 'বন্ধু'},
    {'front': 'Teacher', 'back': 'শিক্ষক'},
    {'front': 'Student', 'back': 'শিক্ষার্থী'},
    {'front': 'Doctor', 'back': 'ডাক্তার'},
    {'front': 'Nurse', 'back': 'নার্স'},
    {'front': 'Farmer', 'back': 'কৃষক'},
    {'front': 'Bird', 'back': 'পাখি'},
    {'front': 'Dog', 'back': 'কুকুর'},
    {'front': 'Cow', 'back': 'গরু'},
    {'front': 'Goat', 'back': 'ছাগল'},
    {'front': 'Horse', 'back': 'ঘোড়া'},
    {'front': 'Lion', 'back': 'সিংহ'},
    {'front': 'Tiger', 'back': 'বাঘ'},
    {'front': 'Elephant', 'back': 'হাতি'},
    {'front': 'Monkey', 'back': 'বানর'},
    {'front': 'Rabbit', 'back': 'খরগোশ'},
    {'front': 'Fish', 'back': 'মাছ'},
    {'front': 'Duck', 'back': 'হাঁস'},
    {'front': 'Chicken', 'back': 'মুরগি'},
    {'front': 'Snake', 'back': 'সাপ'},
    {'front': 'Butterfly', 'back': 'প্রজাপতি'},
    {'front': 'Tree', 'back': 'গাছ'},
    {'front': 'Leaf', 'back': 'পাতা'},
    {'front': 'Root', 'back': 'শিকড়'},
    {'front': 'Grass', 'back': 'ঘাস'},
    {'front': 'Garden', 'back': 'বাগান'},
    {'front': 'Sun', 'back': 'সূর্য'},
    {'front': 'Moon', 'back': 'চাঁদ'},
    {'front': 'Star', 'back': 'তারা'},
    {'front': 'Sky', 'back': 'আকাশ'},
    {'front': 'Cloud', 'back': 'মেঘ'},
    {'front': 'Rain', 'back': 'বৃষ্টি'},
    {'front': 'Wind', 'back': 'বাতাস'},
    {'front': 'River', 'back': 'নদী'},
    {'front': 'Sea', 'back': 'সমুদ্র'},
    {'front': 'Mountain', 'back': 'পাহাড়'},
    {'front': 'Road', 'back': 'রাস্তা'},
    {'front': 'Bridge', 'back': 'সেতু'},
    {'front': 'School', 'back': 'বিদ্যালয়'},
    {'front': 'College', 'back': 'কলেজ'},
    {'front': 'University', 'back': 'বিশ্ববিদ্যালয়'},
    {'front': 'Classroom', 'back': 'শ্রেণিকক্ষ'},
    {'front': 'Desk', 'back': 'ডেস্ক'},
    {'front': 'Chair', 'back': 'চেয়ার'},
    {'front': 'Table', 'back': 'টেবিল'},
    {'front': 'Pen', 'back': 'কলম'},
    {'front': 'Pencil', 'back': 'পেন্সিল'},
    {'front': 'Paper', 'back': 'কাগজ'},
    {'front': 'Notebook', 'back': 'খাতা'},
    {'front': 'Bag', 'back': 'ব্যাগ'},
    {'front': 'Computer', 'back': 'কম্পিউটার'},
    {'front': 'Laptop', 'back': 'ল্যাপটপ'},
    {'front': 'Phone', 'back': 'ফোন'},
    {'front': 'Keyboard', 'back': 'কীবোর্ড'},
    {'front': 'Mouse', 'back': 'মাউস'},
    {'front': 'Screen', 'back': 'পর্দা'},
    {'front': 'Clock', 'back': 'ঘড়ি'},
    {'front': 'Watch', 'back': 'হাতঘড়ি'},
    {'front': 'Door', 'back': 'দরজা'},
    {'front': 'Window', 'back': 'জানালা'},
    {'front': 'Room', 'back': 'কক্ষ'},
    {'front': 'Kitchen', 'back': 'রান্নাঘর'},
    {'front': 'Bedroom', 'back': 'শোবার ঘর'},
    {'front': 'Bathroom', 'back': 'গোসলখানা'},
    {'front': 'Roof', 'back': 'ছাদ'},
    {'front': 'Floor', 'back': 'মেঝে'},
    {'front': 'Bed', 'back': 'বিছানা'},
    {'front': 'Pillow', 'back': 'বালিশ'},
    {'front': 'Blanket', 'back': 'কম্বল'},
    {'front': 'Fan', 'back': 'পাখা'},
    {'front': 'Light', 'back': 'বাতি'},
    {'front': 'Water', 'back': 'পানি'},
    {'front': 'Food', 'back': 'খাবার'},
    {'front': 'Rice', 'back': 'ভাত'},
    {'front': 'Bread', 'back': 'রুটি'},
    {'front': 'Milk', 'back': 'দুধ'},
    {'front': 'Tea', 'back': 'চা'},
    {'front': 'Coffee', 'back': 'কফি'},
    {'front': 'Sugar', 'back': 'চিনি'},
    {'front': 'Salt', 'back': 'লবণ'},
    {'front': 'Fruit', 'back': 'ফল'},
    {'front': 'Banana', 'back': 'কলা'},
    {'front': 'Mango', 'back': 'আম'},
    {'front': 'Orange', 'back': 'কমলা'},
    {'front': 'Grape', 'back': 'আঙুর'},
    {'front': 'Lemon', 'back': 'লেবু'},
    {'front': 'Potato', 'back': 'আলু'},
    {'front': 'Tomato', 'back': 'টমেটো'},
    {'front': 'Onion', 'back': 'পেঁয়াজ'},
    {'front': 'Carrot', 'back': 'গাজর'},
    {'front': 'Egg', 'back': 'ডিম'},
    {'front': 'Meat', 'back': 'মাংস'},
    {'front': 'Market', 'back': 'বাজার'},
    {'front': 'Shop', 'back': 'দোকান'},
    {'front': 'Money', 'back': 'টাকা'},
    {'front': 'Wallet', 'back': 'মানিব্যাগ'},
    {'front': 'Clothes', 'back': 'কাপড়'},
    {'front': 'Shirt', 'back': 'শার্ট'},
    {'front': 'Trousers', 'back': 'প্যান্ট'},
    {'front': 'Shoes', 'back': 'জুতা'},
    {'front': 'Hat', 'back': 'টুপি'},
    {'front': 'Belt', 'back': 'বেল্ট'},
    {'front': 'Bottle', 'back': 'বোতল'},
    {'front': 'Glass', 'back': 'গ্লাস'},
    {'front': 'Plate', 'back': 'থালা'},
    {'front': 'Spoon', 'back': 'চামচ'},
    {'front': 'Bus', 'back': 'বাস'},
    {'front': 'Car', 'back': 'গাড়ি'},
    {'front': 'Train', 'back': 'ট্রেন'},
    {'front': 'Bicycle', 'back': 'সাইকেল'},
    {'front': 'Airplane', 'back': 'বিমান'},
    {'front': 'Boat', 'back': 'নৌকা'},
    {'front': 'Station', 'back': 'স্টেশন'},
    {'front': 'Airport', 'back': 'বিমানবন্দর'},
    {'front': 'Ticket', 'back': 'টিকিট'},
    {'front': 'Map', 'back': 'মানচিত্র'},
    {'front': 'City', 'back': 'শহর'},
    {'front': 'Village', 'back': 'গ্রাম'},
    {'front': 'Country', 'back': 'দেশ'},
    {'front': 'World', 'back': 'বিশ্ব'},
    {'front': 'Countryman', 'back': 'দেশবাসী'},
    {'front': 'Hospital', 'back': 'হাসপাতাল'},
    {'front': 'Police', 'back': 'পুলিশ'},
    {'front': 'Office', 'back': 'অফিস'},
    {'front': 'Company', 'back': 'কোম্পানি'},
    {'front': 'Library', 'back': 'গ্রন্থাগার'},
    {'front': 'Music', 'back': 'সংগীত'},
    {'front': 'Song', 'back': 'গান'},
    {'front': 'Picture', 'back': 'ছবি'},
    {'front': 'Camera', 'back': 'ক্যামেরা'},
    {'front': 'Game', 'back': 'খেলা'},
    {'front': 'Ball', 'back': 'বল'},
    {'front': 'Toy', 'back': 'খেলনা'},
    {'front': 'Key', 'back': 'চাবি'},
    {'front': 'Gift', 'back': 'উপহার'},
    {'front': 'Name', 'back': 'নাম'},
  ];

  @override
  Widget build(BuildContext context) {
    if (cards.isEmpty) {
      return Scaffold(
        backgroundColor: background,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.style_outlined, size: 75, color: Colors.white),
              const SizedBox(height: 15),
              const Text(
                'No Flashcards Available',
                style: TextStyle(color: Colors.white),
              ),
              const SizedBox(height: 15),
              ElevatedButton(
                onPressed: _addCard,
                child: const Text('Create Card'),
              ),
            ],
          ),
        ),
      );
    }

    final card = cards[currentIndex];
    final isFavorite = favorites.contains(card['front']);

    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildProgress(),
            const SizedBox(height: 20),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildStackedFlashcard(card, isFavorite),
                    const SizedBox(height: 25),
                    _buildCardRevealButton(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 15, 20, 10),
      child: Row(
        children: [
          IconButton(
            onPressed: () {
              if (Navigator.canPop(context)) {
                Navigator.pop(context);
              }
            },
            icon: const Icon(Icons.arrow_back, color: Colors.white),
          ),
          const SizedBox(width: 4),
          const Text(
            'Nouns',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const Spacer(),
          IconButton(
            onPressed: _addCard,
            icon: const Icon(Icons.add, color: Colors.white),
          ),
          IconButton(
            onPressed: () {
              setState(() {
                cards.shuffle();
                currentIndex = 0;
                isRevealed = false;
              });
            },
            icon: const Icon(Icons.sync, color: Colors.white),
          ),
          IconButton(
            onPressed: _showOptions,
            icon: const Icon(Icons.filter_list, color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget _buildProgress() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            '${currentIndex + 1}/${cards.length}',
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: LinearProgressIndicator(
              value: (currentIndex + 1) / cards.length,
              minHeight: 5,
              backgroundColor: Colors.white24,
              valueColor: const AlwaysStoppedAnimation(Colors.tealAccent),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStackedFlashcard(
      Map<String, String> card,
      bool isFavorite,
      ) {
    return SizedBox(
      height: 380,
      width: double.infinity,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: 15,
            child: Transform.rotate(
              angle: 0.05,
              child: Container(
                width: 290,
                height: 340,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.4),
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
            ),
          ),
          GestureDetector(
            onHorizontalDragEnd: (details) {
              final velocity = details.primaryVelocity ?? 0;
              if (velocity < -100) {
                _nextCard();
              } else if (velocity > 100) {
                _previousCard();
              }
            },
            child: Transform.rotate(
              angle: -0.04,
              child: Container(
                width: 310,
                height: 355,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(28),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        InkWell(
                          onTap: () {
                            setState(() {
                              if (isFavorite) {
                                favorites.remove(card['front']);
                              } else {
                                favorites.add(card['front']!);
                              }
                            });
                          },
                          child: Icon(
                            isFavorite
                                ? Icons.star_rounded
                                : Icons.star_border_rounded,
                            color: accent,
                            size: 28,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 250),
                      child: Column(
                        key: ValueKey(isRevealed),
                        children: [
                          Text(
                            isRevealed ? 'MEANING' : '',
                            style: TextStyle(
                              color: Colors.grey.shade400,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.2,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            isRevealed ? card['back']! : card['front']!,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 34,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey.shade800,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCardRevealButton() {
    return Container(
      width: 56,
      height: 56,
      decoration: BoxDecoration(
        color: accent,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: IconButton(
        onPressed: () {
          setState(() {
            isRevealed = !isRevealed;
          });
        },
        icon: Icon(
          isRevealed
              ? Icons.visibility_off_rounded
              : Icons.visibility_rounded,
          color: Colors.white,
          size: 24,
        ),
      ),
    );
  }

  void _addCard() {
    final frontController = TextEditingController();
    final backController = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Create Flashcard'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: frontController,
                decoration: const InputDecoration(labelText: 'Word (Front)'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: backController,
                decoration: const InputDecoration(labelText: 'Meaning (Back)'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                final front = frontController.text.trim();
                final back = backController.text.trim();

                if (front.isEmpty || back.isEmpty) return;

                setState(() {
                  cards.add({'front': front, 'back': back});
                  currentIndex = cards.length - 1;
                  isRevealed = false;
                });

                Navigator.pop(dialogContext);
              },
              child: const Text('Save Card'),
            ),
          ],
        );
      },
    ).then((_) {
      frontController.dispose();
      backController.dispose();
    });
  }

  void _showOptions() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(Icons.shuffle_rounded, color: primary),
                title: const Text('Shuffle Cards'),
                onTap: () {
                  setState(() {
                    cards.shuffle();
                    currentIndex = 0;
                    isRevealed = false;
                  });
                  Navigator.pop(sheetContext);
                },
              ),
              ListTile(
                leading: Icon(Icons.favorite_rounded, color: primary),
                title: Text('Favorites (${favorites.length})'),
                onTap: () => Navigator.pop(sheetContext),
              ),
              ListTile(
                leading: Icon(Icons.edit_rounded, color: primary),
                title: const Text('Edit Card'),
                onTap: () {
                  Navigator.pop(sheetContext);
                  _editCard();
                },
              ),
              ListTile(
                leading: Icon(Icons.delete_rounded, color: Colors.red),
                title: const Text('Delete Card'),
                onTap: () {
                  Navigator.pop(sheetContext);
                  _deleteCard();
                },
              ),
              ListTile(
                leading: Icon(Icons.check_circle_rounded, color: Colors.green),
                title: const Text('Mark Complete'),
                onTap: () {
                  Navigator.pop(sheetContext);
                  _markComplete();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _editCard() {
    if (cards.isEmpty) return;

    final card = cards[currentIndex];
    final frontController = TextEditingController(text: card['front']);
    final backController = TextEditingController(text: card['back']);

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Edit Flashcard'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: frontController,
              decoration: const InputDecoration(labelText: 'Word (Front)'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: backController,
              decoration: const InputDecoration(labelText: 'Meaning (Back)'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final front = frontController.text.trim();
              final back = backController.text.trim();

              if (front.isEmpty || back.isEmpty) return;

              setState(() {
                cards[currentIndex] = {
                  'front': front,
                  'back': back,
                };
                isRevealed = false;
              });

              Navigator.pop(dialogContext);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    ).then((_) {
      frontController.dispose();
      backController.dispose();
    });
  }

  void _deleteCard() {
    if (cards.isEmpty) return;

    setState(() {
      favorites.remove(cards[currentIndex]['front']);
      cards.removeAt(currentIndex);

      if (currentIndex >= cards.length && cards.isNotEmpty) {
        currentIndex = cards.length - 1;
      }

      isRevealed = false;
    });
  }

  void _markComplete() {
    if (cards.isEmpty) return;

    final card = cards[currentIndex];

    setState(() {
      completed.add(card);
      cards.removeAt(currentIndex);

      if (currentIndex >= cards.length && cards.isNotEmpty) {
        currentIndex = cards.length - 1;
      }

      isRevealed = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Marked complete')),
    );
  }

  void _nextCard() {
    if (currentIndex >= cards.length - 1) return;

    setState(() {
      currentIndex++;
      isRevealed = false;
    });
  }

  void _previousCard() {
    if (currentIndex <= 0) return;

    setState(() {
      currentIndex--;
      isRevealed = false;
    });
  }
}

