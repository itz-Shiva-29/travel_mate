import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:travel_mate/core/theme/app_theme.dart';
import 'package:travel_mate/features/home/domain/models/destination_model.dart';
import 'package:travel_mate/features/profile/data/profile_repository.dart';
import 'package:travel_mate/features/profile/presentation/widgets/edit_profile_dialog.dart';
import 'package:travel_mate/features/travel/domain/travel_preferences.dart';
import 'package:travel_mate/features/travel/presentation/visit_dialog.dart';

void main() {
  const place = DestinationModel(
    id: 'place',
    name: 'A long destination name in the mountains',
    country: 'India',
    region: 'Himachal Pradesh',
    imageUrl: '',
    rating: 4.7,
    reviewCount: 10,
    description: 'A scenic place.',
    categories: [PlaceCategory.mountains],
    budgetPerDay: 2500,
    budgetCurrency: 'INR',
  );
  final dialogs = <String, Widget Function()>{
    'Edit profile': () => const EditProfileDialog(
      uid: 'u1',
      profile: UserProfile(displayName: 'Shivshankar Gupta'),
    ),
    'Visit': () => const VisitDialog(place: place),
  };
  for (final entry in dialogs.entries) {
    for (final width in [280.0, 320.0, 390.0, 800.0]) {
      for (final dark in [false, true]) {
        for (final scale in [1.0, 2.0]) {
          testWidgets(
            '${entry.key} dialog fits width $width, dark $dark, text $scale',
            (tester) async {
              tester.view.physicalSize = Size(width, 700);
              tester.view.devicePixelRatio = 1;
              addTearDown(tester.view.resetPhysicalSize);
              addTearDown(tester.view.resetDevicePixelRatio);
              await tester.pumpWidget(
                ProviderScope(
                  child: MaterialApp(
                    theme: dark ? AppTheme.dark : AppTheme.light,
                    builder: (context, child) => MediaQuery(
                      data: MediaQuery.of(
                        context,
                      ).copyWith(textScaler: TextScaler.linear(scale)),
                      child: child!,
                    ),
                    home: _Opener(entry.value),
                  ),
                ),
              );
              await tester.pumpAndSettle();
              expect(tester.takeException(), isNull);
            },
          );
        }
      }
    }
  }
}

/// Opens the dialog the way the app does, so real dialog constraints apply.
class _Opener extends StatefulWidget {
  const _Opener(this.build);
  final Widget Function() build;
  @override
  State<_Opener> createState() => _OpenerState();
}

class _OpenerState extends State<_Opener> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      showDialog<void>(context: context, builder: (_) => widget.build());
    });
  }

  @override
  Widget build(BuildContext context) => const Scaffold();
}
