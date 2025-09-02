import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

@RoutePage()
class AddItemScreen extends StatefulWidget {
  const AddItemScreen({super.key});

  @override
  State<AddItemScreen> createState() => _AddItemScreenState();
}

class _AddItemScreenState extends State<AddItemScreen> {
  final _formKey = GlobalKey<FormState>();

  /// Multiple sections (each with image + style + occasion + season)
  List<Map<String, dynamic>> sections = [
    {"image": null, "style": null, "occasion": null, "season": null},
  ];

  final picker = ImagePicker();

  final List<String> styles = ["Casual", "Party", "Formal", "Sporty"];
  final List<String> occasions = ["Work", "Travel", "Event", "Daily"];
  final List<String> seasons = ["Summer", "Winter", "Spring", "Autumn"];

  Future<void> _pickImage(int index) async {
    final pickedFile = await picker.pickImage(
      source: ImageSource.gallery,
    ); // gallery for now
    if (pickedFile != null) {
      setState(() {
        sections[index]["image"] = File(pickedFile.path);
      });
    }
  }

  void _duplicateSection(int index) {
    setState(() {
      sections.add({
        "image": null,
        "style": null,
        "occasion": null,
        "season": null,
      });
    });
  }

  void _saveItems() {
    if (_formKey.currentState!.validate()) {
      // Business logic to save wardrobe items
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Items saved to wardrobe!")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF9F7),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => AutoRouter.of(context).maybePop(),
        ),
        title: const Text(
          "Add Item",
          style: TextStyle(
            fontFamily: "PlaywriteUSTrad",
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: Colors.black87,
          ),
        ),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                /// Dynamic sections
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: sections.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: _buildCard(index),
                    );
                  },
                ),

                const SizedBox(height: 20),

                /// Buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                        side: const BorderSide(color: Color(0xFFF7C27D)),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 14,
                        ),
                      ),
                      onPressed: () {
                        _duplicateSection(sections.length - 1);
                      },
                      child: const Text(
                        "Duplicate",
                        style: TextStyle(
                          color: Color(0xFFF7C27D),
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          fontFamily: "PlaywriteUSModern",
                        ),
                      ),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFFF7C27D),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 14,
                        ),
                      ),
                      onPressed: _saveItems,
                      child: const Text(
                        "Save to Wardrobe",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          fontFamily: "PlaywriteUSModern",
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Card widget with image picker + dropdowns
  Widget _buildCard(int index) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 0,
      color: const Color(0xFFF7F3F0),
      // ✅ Light beige background
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GestureDetector(
              onTap: () => _pickImage(index),
              child: Container(
                height: 140,
                decoration: BoxDecoration(
                  color: Color(0xFFF7C27D),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(
                  child: sections[index]["image"] == null
                      ? Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Icon(
                              Icons.camera_alt,
                              size: 40,
                              color: Colors.white,
                            ),
                            SizedBox(height: 8),
                            Text(
                              "Take a Photo",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                fontFamily: "PlaywriteUSModern",
                                color: Colors.white,
                              ),
                            ),
                          ],
                        )
                      : ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.file(
                            sections[index]["image"],
                            height: 140,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            /// Dropdowns with icons
            _buildStyledDropdown(
              icon: Icons.checkroom,
              placeholder: "Casual",
              items: styles,
              value: sections[index]["style"],
              onChanged: (val) =>
                  setState(() => sections[index]["style"] = val),
            ),
            _buildStyledDropdown(
              icon: Icons.event,
              placeholder: "Party",
              items: occasions,
              value: sections[index]["occasion"],
              onChanged: (val) =>
                  setState(() => sections[index]["occasion"] = val),
            ),
            _buildStyledDropdown(
              icon: Icons.wb_sunny,
              placeholder: "Summer",
              items: seasons,
              value: sections[index]["season"],
              onChanged: (val) =>
                  setState(() => sections[index]["season"] = val),
            ),
          ],
        ),
      ),
    );
  }

  /// Custom styled dropdown (flat, with icon + beige background)
  Widget _buildStyledDropdown({
    required IconData icon,
    required String placeholder,
    required List<String> items,
    required String? value,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          hint: Row(
            children: [
              Icon(icon, color: Colors.black54),
              const SizedBox(width: 12),
              Text(
                placeholder,
                style: const TextStyle(
                  color: Colors.black87,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  fontFamily: "PlaywriteUSModern",
                ),
              ),
            ],
          ),
          items: items
              .map(
                (e) => DropdownMenuItem(
                  value: e,
                  child: Row(
                    children: [
                      Icon(icon, color: Colors.black54, size: 20),
                      const SizedBox(width: 12),
                      Text(
                        e,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          fontFamily: "PlaywriteUSModern",
                        ),
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
