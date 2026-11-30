import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/config/portfolio_config.dart';
import '../core/constants/app_durations.dart';
import '../core/di/service_locator.dart';
import '../core/services/firebase_service.dart';
import '../core/widgets/editorial_shell.dart';
import '../features/about/presentation/pages/about_screen.dart';
import '../features/contact/presentation/pages/contact_screen.dart';
import '../features/education/presentation/pages/education_screen.dart';
import '../features/experience/presentation/pages/experience_screen.dart';
import '../features/home/presentation/pages/home_screen.dart';
import '../features/projects/domain/entities/project_entity.dart';
import '../features/projects/presentation/pages/project_detail_screen.dart';
import '../features/projects/presentation/pages/projects_screen.dart';
import '../features/skills/presentation/pages/skills_screen.dart';

/// Declarative GoRouter configuration with Ivory Editorial transitions.
class AppRouter {
  static GoRouter createRouter() {
    return GoRouter(
      initialLocation: '/',
      routes: [
        ShellRoute(
          builder: (context, state, child) {
            return EditorialShell(
              location: state.uri.path,
              child: child,
            );
          },
          routes: [
            GoRoute(
              path: '/',
              pageBuilder: (context, state) => _editorialPage(
                context: context,
                state: state,
                screenName: 'home',
                child: const HomeScreen(),
              ),
            ),
            GoRoute(
              path: '/about',
              pageBuilder: (context, state) => _editorialPage(
                context: context,
                state: state,
                screenName: 'about',
                child: const AboutScreen(),
              ),
            ),
            GoRoute(
              path: '/skills',
              pageBuilder: (context, state) => _editorialPage(
                context: context,
                state: state,
                screenName: 'skills',
                child: const SkillsScreen(),
              ),
            ),
            GoRoute(
              path: '/experience',
              pageBuilder: (context, state) => _editorialPage(
                context: context,
                state: state,
                screenName: 'experience',
                child: const ExperienceScreen(),
              ),
            ),
            GoRoute(
              path: '/projects',
              pageBuilder: (context, state) => _editorialPage(
                context: context,
                state: state,
                screenName: 'projects',
                child: const ProjectsScreen(),
              ),
            ),
            GoRoute(
              path: '/education',
              pageBuilder: (context, state) => _editorialPage(
                context: context,
                state: state,
                screenName: 'education',
                child: const EducationScreen(),
              ),
            ),
            GoRoute(
              path: '/contact',
              pageBuilder: (context, state) => _editorialPage(
                context: context,
                state: state,
                screenName: 'contact',
                child: const ContactScreen(),
              ),
            ),
          ],
        ),
        GoRoute(
          path: '/projects/:id',
          pageBuilder: (context, state) {
            final extra = state.extra;
            final projectId = state.pathParameters['id'] ?? '';
            final resolved = extra is ProjectEntity
                ? extra
                : _resolveProjectById(projectId);

            return _editorialPage(
              context: context,
              state: state,
              screenName: 'project_$projectId',
              child: ProjectDetailScreen(project: resolved),
            );
          },
        ),
      ],
    );
  }

  static ProjectEntity _resolveProjectById(String id) {
    final config = PortfolioConfig.projects.firstWhere(
      (p) => p.id == id,
      orElse: () => PortfolioConfig.projects.first,
    );
    return ProjectEntity(
      id: config.id,
      numberLabel: config.numberLabel,
      title: config.title,
      subtitle: config.subtitle,
      industry: config.industry,
      description: config.description,
      contributions: config.contributions,
      technologies: config.technologies,
      imageAssetPath: config.imageAssetPath,
      backgroundVideoAssetPath: config.backgroundVideoAssetPath,
      enableSubtleMotionBackdrop: config.enableSubtleMotionBackdrop,
      playStoreUrl: config.playStoreUrl,
      appStoreUrl: config.appStoreUrl,
    );
  }

  static CustomTransitionPage<void> _editorialPage({
    required BuildContext context,
    required GoRouterState state,
    required String screenName,
    required Widget child,
  }) {
    sl<FirebaseService>().logScreenView(screenName);
    final reducedMotion = MediaQuery.disableAnimationsOf(context);

    return CustomTransitionPage<void>(
      key: state.pageKey,
      transitionDuration: reducedMotion ? Duration.zero : AppDurations.medium,
      reverseTransitionDuration:
          reducedMotion ? Duration.zero : AppDurations.fast,
      child: child,
      transitionsBuilder: (context, animation, _, pageChild) {
        if (reducedMotion) return pageChild;
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
        );
        return FadeTransition(
          opacity: curved,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.025),
              end: Offset.zero,
            ).animate(curved),
            child: pageChild,
          ),
        );
      },
    );
  }
}
