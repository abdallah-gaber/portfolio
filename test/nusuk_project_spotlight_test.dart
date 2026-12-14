import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio/features/home/widgets/nusuk_project_spotlight.dart';
import 'package:url_launcher/link.dart';

void main() {
  for (final width in [320.0, 1024.0]) {
    testWidgets(
      'Nusuk spotlight fits and links to the live app at ${width.toInt()}px',
      (tester) async {
        await tester.binding.setSurfaceSize(Size(width, 900));
        addTearDown(() => tester.binding.setSurfaceSize(null));

        await tester.pumpWidget(
          const MaterialApp(
            home: Scaffold(
              body: SingleChildScrollView(child: NusukProjectSpotlight()),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);
        expect(find.text('Nusuk Codes Hub'), findsOneWidget);
        expect(find.text('5,202'), findsOneWidget);
        expect(find.text('30 days to Dec 14, 2026'), findsOneWidget);
        expect(find.text('~45K'), findsOneWidget);
        expect(find.text('Nov 1–Dec 14, 2026'), findsOneWidget);
        expect(find.text('Visit Nusuk Codes Hub'), findsOneWidget);
        final link = tester.widget<Link>(find.byType(Link));
        expect(link.uri, Uri.parse('https://nusuk.abdallahgaber.dev/'));
        expect(link.target, LinkTarget.blank);
      },
    );
  }
}
