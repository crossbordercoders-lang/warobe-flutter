import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/auth/setup.viewmodel.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/text_variant.dart';

@RoutePage()
class SetupScreen extends StatelessWidget {
  ///
  /// Constructor
  ///
  const SetupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SetupViewModel.buildWithProvider(
        builder: (_, __) {
          return _SetupBody();
        },
      ),
      backgroundColor: const Color(0xfff6f6f6),
      appBar: AppBar(
        title: const TextVariant(
          'Setup Environment',
          color: Colors.white,
          fontSize: 20.0,
          fontWeight: FontWeight.bold,
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
        centerTitle: false,
      ),
    );
  }
}

class _SetupBody extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final SetupViewModel model = SetupViewModel.provide(context);
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.only(
          left: 16,
          top: 24,
          right: 16,
          bottom: 64,
        ),
        child: Column(
          children: <Widget>[
            TextFormField(
              textInputAction: TextInputAction.next,
              controller: model.key1Controller,
              decoration: InputDecoration(
                labelText: "Key1",
                hintStyle: TextStyle(
                  fontSize: 16,
                  color: Theme.of(context).primaryColor.withValues(alpha: 0.5),
                ),
                labelStyle: TextStyle(
                  fontSize: 16,
                  color: Theme.of(context).primaryColor.withValues(alpha: 0.5),
                ),
                isDense: true,

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20.0),
                  borderSide: BorderSide(
                    color: Colors.grey.withValues(alpha: 0.5),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              textInputAction: TextInputAction.next,
              controller: model.key2Controller,
              decoration: InputDecoration(
                labelText: "Key2",
                hintStyle: TextStyle(
                  fontSize: 16,
                  color: Theme.of(context).primaryColor.withValues(alpha: 0.5),
                ),
                labelStyle: TextStyle(
                  fontSize: 16,
                  color: Theme.of(context).primaryColor.withValues(alpha: 0.5),
                ),
                isDense: true,

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20.0),
                  borderSide: BorderSide(
                    color: Colors.grey.withValues(alpha: 0.5),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              textInputAction: TextInputAction.done,
              controller: model.key3Controller,
              decoration: InputDecoration(
                labelText: "Key3",
                hintStyle: TextStyle(
                  fontSize: 16,
                  color: Theme.of(context).primaryColor.withValues(alpha: 0.5),
                ),
                labelStyle: TextStyle(
                  fontSize: 16,
                  color: Theme.of(context).primaryColor.withValues(alpha: 0.5),
                ),
                isDense: true,

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20.0),
                  borderSide: BorderSide(
                    color: Colors.grey.withValues(alpha: 0.5),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: () {
                  model.fetchSetupKeys(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).primaryColor,
                ),
                child: TextVariant(
                  'Setup',
                  variantType: TextVariantType.labelLarge,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
