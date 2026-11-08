import 'package:flutter/material.dart';

class FlashcardWidget extends StatelessWidget {
  final String question;
  final String answer;
  final String category;
  final bool isFlipped;
  final VoidCallback onTap;
  final Color primaryColor;

  const FlashcardWidget({
    super.key,
    required this.question,
    required this.answer,
    required this.category,
    required this.isFlipped,
    required this.onTap,
    this.primaryColor = const Color(0xFF582493),
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        transitionBuilder: (Widget child, Animation<double> animation) {
          return ScaleTransition(scale: animation, child: child);
        },
        child: Container(
          key: ValueKey<bool>(isFlipped),
          width: double.infinity,
          height: 220,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: isFlipped ? primaryColor : Colors.white,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: isFlipped ? primaryColor : Colors.grey.shade200,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 15,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Top Row: Category tag & flip indicator icon
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: isFlipped
                          ? Colors.white.withOpacity(0.2)
                          : primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      category,
                      style: TextStyle(
                        color: isFlipped ? Colors.white : primaryColor,
                        fontWeight: FontWeight.w600,
                        fontSize: 11,
                      ),
                    ),
                  ),
                  Icon(
                    Icons.flip_rounded,
                    color: isFlipped ? Colors.white70 : Colors.grey.shade400,
                    size: 20,
                  ),
                ],
              ),

              // Center text: Question or Answer
              Expanded(
                child: Center(
                  child: Text(
                    isFlipped ? answer : question,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: isFlipped ? Colors.white : Colors.black87,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              // Bottom hint footer
              Center(
                child: Text(
                  isFlipped ? 'Tap to view question' : 'Tap to flip & see answer',
                  style: TextStyle(
                    color: isFlipped ? Colors.white70 : Colors.grey.shade400,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}