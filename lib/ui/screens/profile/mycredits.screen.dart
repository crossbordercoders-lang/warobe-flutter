import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:wardrobe_flutter/core/data/models/history.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/credits.viewmodel.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/dot.background.painter.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/loader.dart';

@RoutePage()
class MyCreditsScreen extends StatelessWidget {
  const MyCreditsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CreditsViewModel.buildWithProvider(
      builder: (_, _) => const _MyCredits(),
    );
  }
}

class _MyCredits extends StatelessWidget {
  const _MyCredits();

  @override
  Widget build(BuildContext context) {
    CreditsViewModel model = CreditsViewModel.provide(context);

    return Scaffold(
      backgroundColor: const Color(0xfff8f3ef),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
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
        iconTheme: IconThemeData(color: Colors.black87),
        actions: const [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Icon(Icons.info_outlined),
          ),
        ],
      ),
      body: model.isBlocked
          ? Center(child: Loader())
          : CustomPaint(
              painter: DotBackgroundPainter(),
              child: SingleChildScrollView(
                physics: BouncingScrollPhysics(),
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    // Current Balance
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          const Text(
                            "Current Balance",
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.black54,
                              fontFamily: "PlaywriteUSModern",
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "${model.user?.credits}",
                            style: const TextStyle(
                              fontSize: 40,
                              fontWeight: FontWeight.bold,
                              fontFamily: "PlaywriteUSModern",
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            "1 Outfit = 1 Credits",
                            style: TextStyle(
                              fontSize: 13,
                              fontFamily: "PlaywriteUSModern",
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Top Up Packages
                    Align(
                      alignment: Alignment.centerLeft,
                      child: const Text(
                        "Top Up Packages",
                        style: TextStyle(
                          fontFamily: "PlaywriteUSModern",
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    Column(
                      children: model.packs.map((p) {
                        return CreditPackCard(
                          name: p.name,
                          credits: p.credits,
                          price: p.price.toDouble(),
                          currency: p.currency,
                          onTap: () {
                            model.purchase(context, p);
                          },
                        );
                      }).toList(),
                    ),

                    const SizedBox(height: 16),

                    // Usage History
                    Align(
                      alignment: Alignment.centerLeft,
                      child: const Text(
                        "Usage History",
                        style: TextStyle(
                          fontFamily: "PlaywriteUSModern",
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: model.histories.entries.map((entry) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              model.formatTransactionDate(entry.key),
                              style: const TextStyle(
                                fontFamily: "PlaywriteUSModern",
                                fontSize: 14,
                                color: Colors.black,
                              ),
                            ),
                            const SizedBox(height: 8),
                            ...entry.value.map((tx) {
                              final time = model.formatTime(tx.createdAt);
                              return TransactionItem(
                                summary: tx.summary,
                                time: time,
                                amount: tx.modelValue,
                                type: tx.modelType,
                              );
                            }),
                            const SizedBox(height: 16),
                          ],
                        );
                      }).toList(),
                    ),

                    const SizedBox(height: 24),

                    /// Weekly outfits + balance warning
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: const Text(
                                  "Outfits Generated This Week",
                                  style: TextStyle(
                                    fontFamily: "PlaywriteUSModern",
                                    fontSize: 14,
                                    color: Color(0xFF121417),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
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
                          const SizedBox(height: 12),
                          LinearProgressIndicator(
                            value: 5 / 7,
                            color: const Color(0xFFF2B77A),
                            backgroundColor: Colors.yellow.shade100,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
    );
  }
}

/// Credit Pack Card
class CreditPackCard extends StatelessWidget {
  final String name;
  final int credits;
  final double price;
  final String currency;
  final VoidCallback onTap;

  const CreditPackCard({
    super.key,
    required this.name,
    required this.credits,
    required this.price,
    required this.currency,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    CreditsViewModel model = CreditsViewModel.provide(context);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontFamily: "PlaywriteUSModern",
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "$credits Credit(s) - ${model.formatCurrency(price, currency, context)}",
                  style: const TextStyle(
                    fontFamily: "PlaywriteUSModern",
                    fontSize: 14,
                    color: Color(0xFF78716C),
                  ),
                ),
              ],
            ),
          ),

          ElevatedButton(
            onPressed: onTap,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.grey[200],
              foregroundColor: Colors.black87,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              "Top Up",
              style: TextStyle(
                fontFamily: "PlaywriteUSModern",
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF121417),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Transaction Item
class TransactionItem extends StatelessWidget {
  final String summary;
  final String time;
  final String amount;
  final ModelType type;

  const TransactionItem({
    super.key,
    required this.summary,
    required this.time,
    required this.amount,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    final isCredit = amount.startsWith("+");

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: type == ModelType.outfit
                ? Color(0xFFFEE2E2)
                : Color(0xFFDCFCE7),
            radius: 24,
            child: Icon(
              type == ModelType.outfit
                  ? Icons.checkroom_outlined
                  : Icons.add_outlined,
              color: type == ModelType.outfit
                  ? Color(0xFFDC2626)
                  : Color(0xFF16A34A),
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  summary,
                  style: const TextStyle(
                    fontFamily: "PlaywriteUSModern",
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF3B2E2E),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  time,
                  style: const TextStyle(
                    fontFamily: "PlaywriteUSModern",
                    fontSize: 12,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
          Text(
            amount,
            style: TextStyle(
              fontFamily: "PlaywriteUSModern",
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: isCredit ? Color(0xFFDC2626) : Color(0xFF16A34A),
            ),
          ),
        ],
      ),
    );
  }
}
