import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:travel_mate/core/theme/app_theme.dart';
import 'package:travel_mate/features/admin/data/admin_repository.dart';
import 'package:travel_mate/features/admin/presentation/admin_screen.dart';
import 'package:travel_mate/features/admin/presentation/listing_editor.dart';

void main() {
  for (final width in [320.0, 390.0, 700.0, 1200.0]) {
    for (final dark in [false, true]) {
      for (final scale in [1.0, 2.0]) {
        testWidgets(
          'Admin sections fit width $width, dark $dark, text $scale',
          (tester) async {
            tester.view.physicalSize = Size(width, 900);
            tester.view.devicePixelRatio = 1;
            addTearDown(tester.view.resetPhysicalSize);
            addTearDown(tester.view.resetDevicePixelRatio);
            await tester.pumpWidget(
              ProviderScope(
                overrides: [
                  adminAccessProvider.overrideWith((ref) => Stream.value(true)),
                  adminRecordsProvider.overrideWith(
                    (ref, section) => Stream.value([]),
                  ),
                ],
                child: MaterialApp(
                  theme: dark ? AppTheme.dark : AppTheme.light,
                  builder: (context, child) => MediaQuery(
                    data: MediaQuery.of(
                      context,
                    ).copyWith(textScaler: TextScaler.linear(scale)),
                    child: child!,
                  ),
                  home: const AdminScreen(),
                ),
              ),
            );
            await tester.pump();
            await tester.pump();
            expect(tester.takeException(), isNull);
            for (final tab in [
              'Destinations',
              'Packages',
              'Bookings',
              'Users',
            ]) {
              final finder = find.text(tab);
              if (finder.evaluate().isEmpty) continue;
              await tester.ensureVisible(finder.first);
              await tester.tap(finder.first, warnIfMissed: false);
              await tester.pump();
              await tester.pump();
              expect(tester.takeException(), isNull, reason: 'section $tab');
            }
          },
        );
      }
    }
  }
  for (final section in ['destinations', 'packages']) {
    for (final width in [320.0, 390.0, 1200.0]) {
      for (final scale in [1.0, 2.0]) {
        testWidgets('$section editor fits width $width, text $scale', (
          tester,
        ) async {
          tester.view.physicalSize = Size(width, 900);
          tester.view.devicePixelRatio = 1;
          addTearDown(tester.view.resetPhysicalSize);
          addTearDown(tester.view.resetDevicePixelRatio);
          await tester.pumpWidget(
            ProviderScope(
              child: MaterialApp(
                theme: AppTheme.dark,
                builder: (context, child) => MediaQuery(
                  data: MediaQuery.of(
                    context,
                  ).copyWith(textScaler: TextScaler.linear(scale)),
                  child: child!,
                ),
                home: ListingEditor(section: section),
              ),
            ),
          );
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
        });
      }
    }
  }
}
