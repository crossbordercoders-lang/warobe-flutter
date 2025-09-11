import 'package:flutter/material.dart';

class ChipItem {
  final int id;

  final String name;

  ChipItem(this.id, this.name);
}

class SelectChipMultiple extends StatelessWidget {
  final String label;
  final List<ChipItem> items;
  final Set<int> selectedValues;
  final Function(int value) addChipItem;
  final Function(int value) removeChipItem;

  const SelectChipMultiple({
    super.key,
    required this.label,
    required this.items,
    required this.selectedValues,
    required this.addChipItem,
    required this.removeChipItem,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              fontFamily: "PlaywriteUSModern",
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: items.map((item) {
              final isSelected = selectedValues.contains(item.id);

              return FilterChip(
                label: Text(
                  item.name,
                  style: const TextStyle(
                    fontFamily: "PlaywriteUSModern",
                    fontSize: 13,
                  ),
                ),
                selected: isSelected,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                selectedColor: const Color(0xFFFDBA74),
                onSelected: (bool value) {
                  if (value) {
                    addChipItem.call(item.id);
                  } else {
                    removeChipItem.call(item.id);
                  }
                },
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
