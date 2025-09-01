import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/outfit.list.viewmodel.dart';

@RoutePage()
class MyOutfitScreen extends StatelessWidget {
  const MyOutfitScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return OutfitListViewModel.buildWithProvider(
      builder: (_, _) {
        return _Outfit();
      },
    );
  }
}

class _Outfit extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
