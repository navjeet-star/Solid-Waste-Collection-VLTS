import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vlts_swc/common_utils/common_functions.dart';
import 'package:vlts_swc/features/home/items/dashboard_card_item.dart';
import 'package:vlts_swc/features/home/items/vehicle_stat_card.dart';
import 'package:vlts_swc/models/Items.dart';

void main() {
  group('CommonFunctions.buildNetworkIcon', () {
    testWidgets('DashboardCardItem shows fallback Icon when iconUrl is empty',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: DashboardCardItem(
              item: Items(id: '1', name: 'Attendance', icon: ''),
            ),
          ),
        ),
      );

      expect(find.byIcon(Icons.dashboard_customize_rounded), findsOneWidget);
      expect(find.byType(Image), findsNothing);
      expect(find.text('Attendance'), findsOneWidget);
    });

    testWidgets('VehicleStatCard shows fallback Icon when iconUrl is empty',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: VehicleStatCard(
              item: Items(id: '1', name: 'Tipper', count: 5, icon: ''),
            ),
          ),
        ),
      );

      expect(find.byIcon(Icons.local_shipping_rounded), findsOneWidget);
      expect(find.byType(Image), findsNothing);
      expect(find.text('Tipper'), findsOneWidget);
      expect(find.text('5'), findsOneWidget);
    });

    testWidgets('builds Image.network with configured size for valid URL',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CommonFunctions.buildNetworkIcon(
              iconUrl: 'https://example.com/icon.png',
              width: 40,
              height: 40,
            ),
          ),
        ),
      );

      final imageFinder = find.byType(Image);
      expect(imageFinder, findsOneWidget);
      final image = tester.widget<Image>(imageFinder);
      expect(image.width, 40);
      expect(image.height, 40);
    });
  });
}
