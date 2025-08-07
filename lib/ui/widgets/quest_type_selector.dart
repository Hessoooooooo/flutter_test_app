import 'package:flutter/material.dart';

class QuestTypeSelector extends StatelessWidget {
  final List<String> types;
  final String selectedType;
  final bool isExpanded;
  final VoidCallback onToggle;
  final ValueChanged<String> onSelectType;

  const QuestTypeSelector({
    super.key,
    required this.types,
    required this.selectedType,
    required this.isExpanded,
    required this.onToggle,
    required this.onSelectType,
  });

  @override
  Widget build(BuildContext context) {
    final double expandedWidth = MediaQuery.of(context).size.width * 0.33;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: isExpanded ? expandedWidth : 48,
      decoration: const BoxDecoration(
        color: Colors.transparent,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Hamburger menu icon
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              Feedback.forTap(context); // Haptic feedback only
              onToggle();
            },
            child: const Padding(
              padding: EdgeInsets.all(8),
              child: Icon(Icons.menu, color: Colors.white),
            ),
          ),
          const SizedBox(height: 16),

          // Quest Type Buttons
          if (isExpanded)
            ...types.map((type) {
              final isSelected = type == selectedType;

              return GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  Feedback.forTap(context);
                  onSelectType(type);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                  padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.teal.withOpacity(0.3) : Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    type,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.0,
                    ),
                  ),
                ),
              );
            }).toList(),
        ],
      ),
    );
  }
}