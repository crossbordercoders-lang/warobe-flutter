import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:wardrobe_flutter/app/kernel/routing/app.router.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/main.viewmodel.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/text_variant.dart';

@RoutePage()
class RootScreen extends StatefulWidget {
  ///
  /// Constructor
  ///
  const RootScreen({super.key});

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {
  final List<Map<String, dynamic>> statuses = [
    {
      "title": "Saved",
      "color": Colors.blue,
      "icon": Icons.save,
      "isAddExpense": false,
      "route": ExpListRoute(type: 'S', title: 'Saved'),
    },
    {
      "title": "Processing",
      "color": Colors.orange,
      "icon": Icons.sync,
      "isAddExpense": false,
      "route": ExpListRoute(type: 'P', title: 'Processing'),
    },
    {
      "title": "Approved Not Paid",
      "color": Colors.green,
      "icon": Icons.check_circle,
      "isAddExpense": false,
      "route": ExpListRoute(type: 'ANP', title: 'Approved Not Paid'),
    },
    {
      "title": "Add Expense",
      "color": Color(0xFF0E6C93),
      "icon": Icons.add_circle,
      "isAddExpense": true,
      "route": AddExpenseRoute(),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return MainViewModel.buildWithProvider(
      builder: (_, __) {
        return _RootScreenBody(statuses);
      },
    );
  }
}

///
/// [_RootScreenBody]
///
class _RootScreenBody extends StatelessWidget {
  ///
  /// Constructor
  ///
  const _RootScreenBody(this.statuses);

  final List<Map<String, dynamic>> statuses;

  @override
  Widget build(BuildContext context) {
    MainViewModel model = MainViewModel.provide(context);

    return Scaffold(
      key: model.scaffoldKey,
      resizeToAvoidBottomInset: true,
      backgroundColor: const Color(0xfff6f6f6),
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarBrightness: Brightness.light,
        ),
        title: const TextVariant(
          'My Expenses',
          color: Colors.white,
          fontSize: 20.0,
          fontWeight: FontWeight.bold,
        ),
        actions: <Widget>[
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: IconButton(
              onPressed: () {
                model.openProfile(context);
              },
              icon: const Icon(Icons.person),
            ),
          ),
        ],
      ),
      body: ListView.builder(
        padding: EdgeInsets.symmetric(vertical: 8),
        itemCount: statuses.length,
        itemBuilder: (context, index) {
          return Card(
            elevation: 5,
            margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Container(
              decoration: BoxDecoration(
                color: statuses[index]["color"],
                borderRadius: BorderRadius.circular(15),
              ),
              child: ListTile(
                contentPadding: EdgeInsets.all(16),
                leading: Icon(
                  statuses[index]["icon"],
                  color: Colors.white,
                  size: 30,
                ),
                title: Text(
                  statuses[index]["title"],
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                trailing: Icon(Icons.arrow_forward_ios, color: Colors.white),
                onTap: () {
                  AutoRouter.of(context).push(statuses[index]["route"]);
                },
              ),
            ),
          );
        },
      ),
      // floatingActionButton: FloatingActionButton.extended(
      //   backgroundColor: Theme.of(context).primaryColor,
      //   onPressed: () {
      //     model.navigateToAddExpense(context);
      //   },
      //   label: const TextVariant('Add Expense', color: Colors.white),
      // ),
    );
  }
}
