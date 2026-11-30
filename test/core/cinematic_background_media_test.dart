import 'package:ajith_dev_portfolio/core/config/portfolio_config.dart';
import 'package:ajith_dev_portfolio/core/widgets/cinematic_background_media.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CinematicBackgroundMedia', () {
    testWidgets(
      'renders static fallback image immediately and preserves child content when video fails',
      (WidgetTester tester) async {
        await tester.pumpWidget(
          const MaterialApp(
            home: Scaffold(
              body: CinematicBackgroundMedia(
                fallbackImageAssetPath: 'assets/images/hero_workspace.jpg',
                videoAssetPath: 'assets/videos/missing_or_unsupported.mp4',
                child: Center(child: Text("HELLO, I'M AJITH")),
              ),
            ),
          ),
        );

        await tester.pump(const Duration(milliseconds: 400));

        expect(find.byType(Image), findsOneWidget);
        expect(find.text("HELLO, I'M AJITH"), findsOneWidget);
      },
    );

    testWidgets(
      'skips video initialization and subtle motion when reduced motion is requested',
      (WidgetTester tester) async {
        await tester.pumpWidget(
          MediaQuery(
            data: const MediaQueryData(disableAnimations: true),
            child: MaterialApp(
              home: Scaffold(
                body: CinematicBackgroundMedia(
                  fallbackImageAssetPath:
                      PortfolioConfig.profile.heroFallbackImageAssetPath,
                  videoAssetPath: PortfolioConfig.profile.heroVideoAssetPath,
                  enableSubtleMotionFallback: true,
                  child: const Center(child: Text('REDUCED MOTION SAFE')),
                ),
              ),
            ),
          ),
        );

        await tester.pumpAndSettle();

        expect(find.byType(Image), findsOneWidget);
        expect(find.text('REDUCED MOTION SAFE'), findsOneWidget);
      },
    );
  });
}
