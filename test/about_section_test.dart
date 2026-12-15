import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio/features/home/sections/about_section.dart';
import 'package:portfolio/shared/widgets/glass_card.dart';
import 'package:visibility_detector/visibility_detector.dart';

void main() {
  for (final width in [320.0, 390.0, 1280.0]) {
    testWidgets('About bio keeps bottom padding at ${width.toInt()}px', (
      tester,
    ) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = Size(width, 950);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final visibility = VisibilityDetectorController.instance;
      final originalInterval = visibility.updateInterval;
      visibility.updateInterval = Duration.zero;
      addTearDown(() => visibility.updateInterval = originalInterval);

      await tester.pumpWidget(
        MaterialApp(
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: const TextScaler.linear(1.3)),
            child: child!,
          ),
          home: const Scaffold(
            body: SingleChildScrollView(child: AboutSection()),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final bio = find.textContaining('At Link Development');
      final card = find.ancestor(of: bio, matching: find.byType(GlassCard));
      expect(tester.takeException(), isNull);
      expect(
        tester.getRect(card).bottom - tester.getRect(bio).bottom,
        greaterThanOrEqualTo(20),
      );
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpAndSettle();
    });
  }
}
