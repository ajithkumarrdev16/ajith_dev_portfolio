import 'package:ajith_dev_portfolio/app/app.dart';
import 'package:ajith_dev_portfolio/core/config/portfolio_config.dart';
import 'package:ajith_dev_portfolio/core/di/service_locator.dart';
import 'package:ajith_dev_portfolio/core/services/firebase_service.dart';
import 'package:ajith_dev_portfolio/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  setUp(() async {
    await setupServiceLocator(firebaseService: FirebaseService());
  });

  testWidgets(
    'renders Ivory Editorial portfolio on standard mobile viewport and navigates all 7 screens',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(412, 915);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(const PortfolioApp());
      await tester.pump(const Duration(milliseconds: 900));

      // Verify Ivory Editorial palette & Home cinematic hero
      final materialApp =
          tester.widget<MaterialApp>(find.byType(MaterialApp));
      expect(
        materialApp.theme?.scaffoldBackgroundColor,
        AppColors.primaryBackground,
      );
      expect(AppColors.primaryBackground, const Color(0xFFF7F5EF));
      expect(AppColors.primaryAccent, const Color(0xFFB66A46));

      expect(find.text("HELLO, I'M"), findsOneWidget);
      expect(find.text('AJITH KUMAR.'), findsOneWidget);
      expect(
        find.text('Flutter Developer & Mobile Application Engineer.'),
        findsOneWidget,
      );
      expect(find.text('Explore My Work'), findsOneWidget);
      expect(find.text("Let's Connect"), findsOneWidget);

      // Verify Top Nav links exist
      expect(find.text('About'), findsWidgets);
      expect(find.text('Work'), findsWidgets);
      expect(find.text('Contact'), findsWidgets);

      // Navigate to Selected Projects via Explore My Work CTA
      await tester.tap(find.text('Explore My Work'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 900));
      expect(find.text('Projects built with purpose.'), findsOneWidget);
      expect(find.text('SEMINGO'), findsOneWidget);
      expect(find.text('UNGARENT'), findsOneWidget);

      // Open Case Study Detail for SEMINGO
      final viewDetails = find.text('View Details').first;
      await tester.ensureVisible(viewDetails);
      await tester.pump();
      await tester.tap(viewDetails);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 900));
      expect(find.text('01 / PROJECT OVERVIEW'), findsOneWidget);
      expect(find.text('02 / THE PRODUCT'), findsOneWidget);
      expect(find.text('03 / MY CONTRIBUTIONS'), findsOneWidget);
      expect(find.text('04 / TECHNOLOGIES USED'), findsOneWidget);
      expect(find.text('05 / APPLICATION LINKS'), findsOneWidget);

      // Back to Selected Projects
      await tester.tap(find.byTooltip('Back'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 700));

      // Open Drawer for Technical Skills
      await tester.tap(find.byTooltip('Open Menu'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 600));
      await tester.tap(find.text('Technical Skills'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 900));
      expect(find.text('Tools of my craft.'), findsOneWidget);
      expect(find.text('MOBILE DEVELOPMENT'), findsWidgets);

      // Navigate to Experience via Bottom Nav
      await tester.tap(find.text('Experience').last);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 900));
      expect(find.text('Experience that shapes my work.'), findsOneWidget);
      expect(find.text('Team Tweaks Technologies'), findsOneWidget);

      // Navigate to Education via Drawer
      await tester.tap(find.byTooltip('Open Menu'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 600));
      await tester.tap(
        find.descendant(
          of: find.byType(Drawer),
          matching: find.text('Education'),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 900));
      expect(find.text('Education.'), findsOneWidget);
      expect(find.text('B.Sc. Computer Science'), findsOneWidget);
      expect(find.text('Bharath University College'), findsOneWidget);
      expect(find.text('78.9%'), findsOneWidget);

      // Navigate to About via Bottom Nav
      await tester.tap(find.text('About').last);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 900));
      expect(
        find.text('Building digital experiences with purpose.'),
        findsOneWidget,
      );
      expect(find.text('3+'), findsOneWidget);

      // Navigate to Contact & verify GitHub hidden + Download Resume + form validation
      await tester.tap(find.text('Contact').last);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 900));
      expect(
        find.text("Let's build something meaningful."),
        findsOneWidget,
      );
      expect(find.text('Download Resume'), findsOneWidget);
      expect(
        PortfolioConfig.profile.resumeUrl,
        'https://ajith-dev-portfolio.web.app/resume/Ajith_Kumar_R_Resume.pdf',
      );
      expect(find.text('GitHub'), findsNothing);

      final sendBtn = find.text('Send Message');
      await tester.ensureVisible(sendBtn);
      await tester.pump();
      await tester.tap(sendBtn);
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('Please enter your name.'), findsOneWidget);
    },
  );

  testWidgets(
    'renders cleanly on compact 360px phone and 840px tablet without overflow',
    (WidgetTester tester) async {
      // Compact 360px mobile
      tester.view.physicalSize = const Size(360, 780);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(const PortfolioApp());
      await tester.pump(const Duration(milliseconds: 900));
      expect(find.text('AJITH KUMAR.'), findsOneWidget);

      // Tablet 840px layout
      tester.view.physicalSize = const Size(840, 1024);
      await tester.pump(const Duration(milliseconds: 400));

      await tester.tap(find.text('Work').first);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 900));
      expect(find.text('SEMINGO'), findsOneWidget);
      expect(find.text('BRAKE TIME'), findsOneWidget);

      await tester.tap(find.text('About').first);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 900));
      expect(
        find.text('Building digital experiences with purpose.'),
        findsOneWidget,
      );
    },
  );
}
