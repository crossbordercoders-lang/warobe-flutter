import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/dot.background.painter.dart';

@RoutePage()
class MyCreditsScreen extends StatelessWidget {
  const MyCreditsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff8f3ef),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: const Text(
          "My Credits",
          style: TextStyle(
            fontFamily: "PlaywriteUSModern",
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF121417),
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.info_outline, color: Colors.black),
          ),
        ],
      ),
      body: CustomPaint(
        painter: DotBackgroundPainter(),
        child: Column(
          children: [
            /// Sticky Top Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 8),
                  const Text(
                    "Current Balance: 120 Credits",
                    style: TextStyle(
                      fontFamily: "PlaywriteUSModern",
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF121417),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "1 Outfit = 10 Credits",
                    style: TextStyle(
                      fontFamily: "PlaywriteUSModern",
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFF2B77A),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                        minimumSize: const Size.fromRadius(24),
                        elevation: 3,
                      ),
                      child: const Text(
                        "Top Up Credits",
                        style: TextStyle(
                          fontFamily: "PlaywriteUSModern",
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            /// Scrollable Section
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Top Up Credits Section
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: const [
                              Expanded(
                                child: Text(
                                  "Top Up Credits",
                                  style: TextStyle(
                                    fontFamily: "PlaywriteUSModern",
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF121417),
                                  ),
                                ),
                              ),
                              Icon(Icons.close, color: Colors.black),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              _creditButton("+50"),
                              _creditButton("+100", isSelected: true),
                              _creditButton("+200"),
                            ],
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            "Processing credit.",
                            style: TextStyle(
                              fontFamily: "PlaywriteUSModern",
                              fontSize: 13,
                              color: Colors.grey,
                            ),
                          ),
                          const SizedBox(height: 8),
                          LinearProgressIndicator(
                            value: 0.5,
                            color: const Color(0xFFF2B77A),
                            backgroundColor: Colors.grey.shade300,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    /// Usage History Section
                    const Text(
                      "Usage History",
                      style: TextStyle(
                        fontFamily: "PlaywriteUSModern",
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF121417),
                      ),
                    ),
                    const SizedBox(height: 16),
                    _historyItem("Generated Outfit", "10:45 AM", -10),
                    _historyItem("Generated Outfit", "10:45 AM", -10),
                    _historyItem("Generated Outfit", "10:45 AM", -10),
                    _historyItem("Generated Outfit", "10:45 AM", -10),
                    _historyItem("Top Up", "09:12 AM", 100, isCredit: true),
                    _historyItem("Top Up", "09:12 AM", 100, isCredit: true),
                    _historyItem("Top Up", "09:12 AM", 100, isCredit: true),
                    _historyItem("Top Up", "09:12 AM", 100, isCredit: true),
                    _historyItem("Top Up", "09:12 AM", 100, isCredit: true),
                    const SizedBox(height: 12),
                    const Text(
                      "Yesterday, Aug 24, 2025",
                      style: TextStyle(
                        fontFamily: "PlaywriteUSModern",
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
                    _historyItem("Generated Outfit", "03:20 PM", -10),

                    const SizedBox(height: 24),

                    /// Outfits Generated This Week
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Outfits Generated This Week",
                            style: TextStyle(
                              fontFamily: "PlaywriteUSModern",
                              fontSize: 14,
                              color: Color(0xFF121417),
                            ),
                          ),
                          const SizedBox(height: 12),
                          LinearProgressIndicator(
                            value: 5 / 7,
                            color: const Color(0xFFF2B77A),
                            backgroundColor: Colors.yellow.shade100,
                          ),
                          const SizedBox(height: 8),
                          const Align(
                            alignment: Alignment.centerRight,
                            child: Text(
                              "5/7",
                              style: TextStyle(
                                fontFamily: "PlaywriteUSModern",
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF121417),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    /// Low Balance Warning
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.orange),
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.yellow.shade50,
                      ),
                      child: const Center(
                        child: Text(
                          "Low balance! Top up to keep generating outfits.",
                          style: TextStyle(
                            fontFamily: "PlaywriteUSModern",
                            fontSize: 14,
                            color: Colors.brown,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Helper widget for credit buttons
  static Widget _creditButton(String text, {bool isSelected = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFFF2B77A) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontFamily: "PlaywriteUSModern",
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: isSelected ? Colors.white : const Color(0xFF121417),
        ),
      ),
    );
  }

  /// Helper widget for history items
  static Widget _historyItem(
    String title,
    String time,
    int amount, {
    bool isCredit = false,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(
            title.contains("Outfit") ? Icons.auto_awesome : Icons.credit_card,
            color: Colors.black,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: "PlaywriteUSModern",
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF121417),
                  ),
                ),
                Text(
                  time,
                  style: const TextStyle(
                    fontFamily: "PlaywriteUSModern",
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          Text(
            (isCredit ? "+" : "") + amount.toString(),
            style: TextStyle(
              fontFamily: "PlaywriteUSModern",
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: isCredit ? Colors.green : Colors.red,
            ),
          ),
        ],
      ),
    );
  }
}
