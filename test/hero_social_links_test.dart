import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio/features/home/sections/hero_section.dart';

void main() {
  for (final width in [390.0, 1440.0]) {
    testWidgets('Hero social labels fit at ${width.toInt()}px', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = Size(width, 1000);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      var linkedInOpened = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: HeroSection(
                onViewProjects: () {},
                onViewCv: () {},
                onDownloadCv: () {},
                onContact: () {},
                onGithub: () {},
                onLinkedIn: () => linkedInOpened = true,
              ),
            ),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 1500));

      for (final name in ['LinkedIn', 'Email']) {
        final label = find.text(name);
        final button = find.ancestor(
          of: label,
          matching: find.byWidgetPredicate(
            (widget) => widget is OutlinedButton,
          ),
        );
        final labelBounds = tester.getRect(label);
        final buttonBounds = tester.getRect(button);
        expect(labelBounds.right, lessThan(buttonBounds.right - 8));
        expect(labelBounds.left, greaterThan(buttonBounds.left + 8));
        expect(label.hitTestable(), findsOneWidget);
      }

      await tester.tap(find.text('LinkedIn'));
      expect(linkedInOpened, isTrue);
      expect(tester.takeException(), isNull);
    });
  }
}
