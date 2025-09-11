import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/expenses.viewmodel.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/dot.background.painter.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/loader.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/text_variant.dart';

@RoutePage()
class ExpListScreen extends StatelessWidget {
  const ExpListScreen({super.key, required this.title, required this.type});

  final String type;
  final String title;

  @override
  Widget build(BuildContext context) {
    return ExpensesViewModel.buildWithProvider(
      builder: (_, _) {
        return _ExpListScreen(title: title);
      },
      type: type,
    );
  }
}

///
/// [_ExpListScreen]
///
class _ExpListScreen extends StatelessWidget {
  ///
  /// Constructor
  ///
  const _ExpListScreen({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    ExpensesViewModel model = ExpensesViewModel.provide(context);

    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: const Color(0xfff6f6f6),
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarBrightness: Brightness.light,
        ),
        title: TextVariant(
          title,
          color: Colors.white,
          fontSize: 20.0,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: CustomPaint(
        painter: DotBackgroundPainter(),
        child: model.isBlocked
            ? Center(child: Loader())
            : model.expenses.isEmpty
            ? Center(child: TextVariant('No Expense Found'))
            : ListView.builder(
                itemCount: model.expenses.length,
                padding: const EdgeInsets.all(16.0),
                itemBuilder: (context, index) {
                  final item = model.expenses[index];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 8,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: 20,
                      ),
                      leading: const Icon(
                        Icons.event_note,
                        color: Colors.deepPurple,
                      ),
                      title: Text(
                        item.expId ?? '',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      subtitle: Text(
                        "Created on: ${DateFormat("dd MMMM yyyy").format(DateFormat("yyyy-MM-dd").parse(item.expDate.toString()))}",
                        style: const TextStyle(
                          fontSize: 15,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
