import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../config/portfolio_config.dart';
import '../constants/app_durations.dart';
import '../constants/app_radius.dart';
import '../constants/app_spacing.dart';
import '../extensions/context_extensions.dart';
import '../typography/app_typography.dart';
import '../utils/portfolio_actions.dart';

/// Top-level route destinations in the Ivory Editorial portfolio.
enum PortfolioDestination {
  home(path: '/', navLabel: 'Home', fullTitle: 'Home', icon: Icons.home_outlined),
  about(
    path: '/about',
    navLabel: 'About',
    fullTitle: 'About Me',
    icon: Icons.person_outline_rounded,
  ),
  skills(
    path: '/skills',
    navLabel: 'Skills',
    fullTitle: 'Technical Skills',
    icon: Icons.tune_rounded,
  ),
  experience(
    path: '/experience',
    navLabel: 'Experience',
    fullTitle: 'Professional Experience',
    icon: Icons.work_outline_rounded,
  ),
  projects(
    path: '/projects',
    navLabel: 'Work',
    fullTitle: 'Selected Projects',
    icon: Icons.layers_outlined,
  ),
  education(
    path: '/education',
    navLabel: 'Education',
    fullTitle: 'Education',
    icon: Icons.school_outlined,
  ),
  contact(
    path: '/contact',
    navLabel: 'Contact',
    fullTitle: 'Contact',
    icon: Icons.mail_outline_rounded,
  );

  const PortfolioDestination({
    required this.path,
    required this.navLabel,
    required this.fullTitle,
    required this.icon,
  });

  final String path;
  final String navLabel;
  final String fullTitle;
  final IconData icon;

  static PortfolioDestination fromLocation(String location) {
    if (location.startsWith('/about')) return PortfolioDestination.about;
    if (location.startsWith('/skills')) return PortfolioDestination.skills;
    if (location.startsWith('/experience')) {
      return PortfolioDestination.experience;
    }
    if (location.startsWith('/projects')) return PortfolioDestination.projects;
    if (location.startsWith('/education')) return PortfolioDestination.education;
    if (location.startsWith('/contact')) return PortfolioDestination.contact;
    return PortfolioDestination.home;
  }
}

const List<PortfolioDestination> _bottomBarDestinations = [
  PortfolioDestination.home,
  PortfolioDestination.about,
  PortfolioDestination.projects,
  PortfolioDestination.experience,
  PortfolioDestination.contact,
];

/// Persistent Ivory Editorial shell with top navigation bar, drawer, and minimal bottom nav.
class EditorialShell extends StatelessWidget {
  const EditorialShell({
    super.key,
    required this.location,
    required this.child,
  });

  final String location;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final active = PortfolioDestination.fromLocation(location);
    final scaffoldKey = GlobalKey<ScaffoldState>();

    return Scaffold(
      key: scaffoldKey,
      backgroundColor: palette.background,
      drawer: _EditorialDrawer(active: active),
      body: Column(
        children: [
          // Top Editorial Navigation Bar
          Container(
            decoration: BoxDecoration(
              color: palette.background,
              border: Border(
                bottom: BorderSide(color: palette.border, width: 1),
              ),
            ),
            child: SafeArea(
              bottom: false,
              child: SizedBox(
                height: 58,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
                  child: Row(
                    children: [
                      // AJ. Personal Logo
                      InkWell(
                        onTap: () => context.go(PortfolioDestination.home.path),
                        borderRadius: BorderRadius.circular(AppRadius.xs),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 4,
                            vertical: 6,
                          ),
                          child: Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: 'AJ',
                                  style: context.textTheme.titleLarge?.copyWith(
                                    color: palette.primaryText,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: -0.4,
                                  ),
                                ),
                                TextSpan(
                                  text: '.',
                                  style: context.textTheme.titleLarge?.copyWith(
                                    color: palette.primaryAccent,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Expanded(
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.centerRight,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                _TopNavLink(
                                  label: 'Home',
                                  selected: active == PortfolioDestination.home,
                                  onTap: () =>
                                      context.go(PortfolioDestination.home.path),
                                ),
                                const SizedBox(width: 8),
                                _TopNavLink(
                                  label: 'About',
                                  selected: active == PortfolioDestination.about,
                                  onTap: () => context
                                      .go(PortfolioDestination.about.path),
                                ),
                                const SizedBox(width: 8),
                                _TopNavLink(
                                  label: 'Work',
                                  selected:
                                      active == PortfolioDestination.projects,
                                  onTap: () => context
                                      .go(PortfolioDestination.projects.path),
                                ),
                                const SizedBox(width: 8),
                                _TopNavLink(
                                  label: 'Contact',
                                  selected:
                                      active == PortfolioDestination.contact,
                                  onTap: () => context
                                      .go(PortfolioDestination.contact.path),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 4),
                      // Minimal Menu Icon
                      IconButton(
                        tooltip: 'Open Menu',
                        visualDensity: VisualDensity.compact,
                        padding: const EdgeInsets.all(6),
                        constraints: const BoxConstraints(
                          minWidth: 36,
                          minHeight: 36,
                        ),
                        onPressed: () => scaffoldKey.currentState?.openDrawer(),
                        icon: Icon(
                          Icons.menu_rounded,
                          size: 20,
                          color: palette.primaryText,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Routed Screen Content
          Expanded(child: child),
        ],
      ),
      bottomNavigationBar: _EditorialBottomBar(active: active),
    );
  }
}

class _TopNavLink extends StatelessWidget {
  const _TopNavLink({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadius.xs),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: context.textTheme.labelLarge?.copyWith(
                fontSize: 13,
                color: selected
                    ? palette.primaryAccent
                    : palette.secondaryText,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
            const SizedBox(height: 2),
            AnimatedContainer(
              duration: AppDurations.fast,
              width: selected ? 14 : 0,
              height: 1.5,
              color: palette.primaryAccent,
            ),
          ],
        ),
      ),
    );
  }
}

class _EditorialBottomBar extends StatelessWidget {
  const _EditorialBottomBar({required this.active});

  final PortfolioDestination active;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Container(
      decoration: BoxDecoration(
        color: palette.card,
        border: Border(
          top: BorderSide(color: palette.border, width: 1),
        ),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 62,
          child: Row(
            children: [
              for (final dest in _bottomBarDestinations)
                Expanded(
                  child: _BottomNavItem(
                    destination: dest,
                    selected: active == dest,
                    onTap: () => context.go(dest.path),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BottomNavItem extends StatelessWidget {
  const _BottomNavItem({
    required this.destination,
    required this.selected,
    required this.onTap,
  });

  final PortfolioDestination destination;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final reducedMotion = context.prefersReducedMotion;

    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          AnimatedContainer(
            duration: reducedMotion ? Duration.zero : AppDurations.fast,
            curve: Curves.easeOutCubic,
            height: 2,
            width: selected ? 28 : 0,
            color: palette.primaryAccent,
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  destination.icon,
                  size: 20,
                  color: selected
                      ? palette.primaryAccent
                      : palette.mutedText,
                ),
                const SizedBox(height: 3),
                Text(
                  destination.navLabel,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.labelSmall?.copyWith(
                    fontSize: 10.5,
                    letterSpacing: 0.3,
                    color: selected
                        ? palette.primaryText
                        : palette.secondaryText,
                    fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EditorialDrawer extends StatelessWidget {
  const _EditorialDrawer({required this.active});

  final PortfolioDestination active;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    const profile = PortfolioConfig.profile;

    return Drawer(
      backgroundColor: palette.background,
      surfaceTintColor: Colors.transparent,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: 'AJ',
                          style: context.textTheme.headlineMedium,
                        ),
                        TextSpan(
                          text: '.',
                          style: context.textTheme.headlineMedium?.copyWith(
                            color: palette.primaryAccent,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: Icon(Icons.close_rounded, color: palette.primaryText),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                '${profile.fullName} — ${profile.role}',
                style: context.textTheme.bodySmall,
              ),
              const SizedBox(height: AppSpacing.md),
              Divider(color: palette.border),
              const SizedBox(height: AppSpacing.md),
              Expanded(
                child: ListView.separated(
                  itemCount: PortfolioDestination.values.length,
                  separatorBuilder: (_, _) =>
                      Divider(color: palette.border.withValues(alpha: 0.65)),
                  itemBuilder: (context, index) {
                    final dest = PortfolioDestination.values[index];
                    final selected = active == dest;
                    return ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 2,
                      ),
                      leading: Text(
                        '0${index + 1}',
                        style: AppTypography.label(
                          color: selected
                              ? palette.primaryAccent
                              : palette.mutedText,
                          size: 11,
                        ),
                      ),
                      title: Text(
                        dest.fullTitle,
                        style: context.textTheme.titleMedium?.copyWith(
                          color: selected
                              ? palette.primaryAccent
                              : palette.primaryText,
                          fontWeight:
                              selected ? FontWeight.w600 : FontWeight.w500,
                        ),
                      ),
                      trailing: Icon(
                        Icons.arrow_forward_ios_rounded,
                        size: 13,
                        color: selected
                            ? palette.primaryAccent
                            : palette.mutedText,
                      ),
                      onTap: () {
                        Navigator.of(context).pop();
                        context.go(dest.path);
                      },
                    );
                  },
                ),
              ),
              Divider(color: palette.border),
              const SizedBox(height: AppSpacing.md),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () {
                    Navigator.of(context).pop();
                    PortfolioActions.openOrPreviewResume(context);
                  },
                  icon: const Icon(Icons.description_outlined, size: 18),
                  label: const Text('Resume Snapshot'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
