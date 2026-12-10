import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:travel_mate/core/theme/app_theme.dart';
import 'package:travel_mate/features/auth/domain/models/user_model.dart';
import 'package:travel_mate/features/auth/presentation/providers/auth_provider.dart';
import 'package:travel_mate/features/home/domain/models/destination_model.dart';
import 'package:travel_mate/features/home/domain/models/package_model.dart';
import 'package:travel_mate/features/navigation/presentation/screens/main_navigation_screen.dart';
import 'package:travel_mate/features/planner/data/planner_repository.dart';
import 'package:travel_mate/features/profile/data/profile_photo_repository.dart';
import 'package:travel_mate/features/profile/data/profile_repository.dart';
import 'package:travel_mate/features/travel/data/travel_repository.dart';
import 'package:travel_mate/features/travel/data/visited_repository.dart';
import 'package:travel_mate/features/travel/domain/travel_preferences.dart';

const _places = [
  DestinationModel(
    id: 'p1',
    name: 'A long destination name in the mountains',
    country: 'India',
    region: 'Himachal Pradesh',
    imageUrl: '',
    rating: 4.7,
    reviewCount: 10,
    description: 'A scenic place to explore with friends and family.',
    categories: [PlaceCategory.mountains, PlaceCategory.trekking],
    budgetPerDay: 2500,
    budgetCurrency: 'INR',
  ),
  DestinationModel(
    id: 'p2',
    name: 'Goa',
    country: 'India',
    region: 'Goa',
    imageUrl: '',
    rating: 4.4,
    reviewCount: 200,
    description: 'Beaches and food.',
    categories: [PlaceCategory.beach],
    budgetPerDay: 3000,
    budgetCurrency: 'INR',
  ),
];
const _packages = [
  PackageModel(
    id: 'k1',
    title: 'A thoughtfully planned mountain getaway with friends',
    destination: 'Himachal Pradesh, India',
    imageUrl: '',
    pricePerPerson: 12000,
    currency: 'INR',
    durationDays: 4,
    rating: 4.5,
    includes: ['Hotel', 'Breakfast'],
  ),
];

void main() {
  const tabs = ['Home', 'Explore', 'Trips', 'Bookings', 'Profile'];
  for (var tab = 0; tab < 5; tab++) {
    for (final width in [320.0, 390.0, 800.0, 1440.0]) {
      for (final dark in [false, true]) {
        for (final scale in [1.0, 2.0]) {
          testWidgets(
            '${tabs[tab]} tab fits width $width, dark $dark, text $scale',
            (tester) async {
              tester.view.physicalSize = Size(width, 900);
              tester.view.devicePixelRatio = 1;
              addTearDown(tester.view.resetPhysicalSize);
              addTearDown(tester.view.resetDevicePixelRatio);
              await tester.pumpWidget(
                ProviderScope(
                  overrides: [
                    currentUserProvider.overrideWithValue(
                      const UserModel(
                        uid: 'u1',
                        email: 'shiv@example.com',
                        displayName: 'Shivshankar Gupta',
                      ),
                    ),
                    destinationsProvider.overrideWith(
                      (ref) => Stream.value(_places),
                    ),
                    packagesProvider.overrideWith(
                      (ref) => Stream.value(_packages),
                    ),
                    wishlistProvider.overrideWith(
                      (ref) => Stream.value({'p1'}),
                    ),
                    bookingsProvider.overrideWith((ref) => Stream.value([])),
                    itinerariesProvider.overrideWith((ref) => Stream.value([])),
                    visitedProvider.overrideWith((ref) => Stream.value([])),
                    profileProvider.overrideWith(
                      (ref) => Stream.value(
                        const UserProfile(displayName: 'Shivshankar Gupta'),
                      ),
                    ),
                    profilePhotoProvider(
                      'u1',
                    ).overrideWith((ref) async => null),
                  ],
                  child: MaterialApp(
                    theme: dark ? AppTheme.dark : AppTheme.light,
                    builder: (context, child) => MediaQuery(
                      data: MediaQuery.of(
                        context,
                      ).copyWith(textScaler: TextScaler.linear(scale)),
                      child: child!,
                    ),
                    home: MainNavigationScreen(routeIndex: tab),
                  ),
                ),
              );
              await tester.pump();
              await tester.pump(const Duration(milliseconds: 300));
              expect(tester.takeException(), isNull);
              if (tab == 4) {
                expect(find.textContaining('Shivshankar'), findsWidgets);
              }
            },
          );
        }
      }
    }
  }
}
