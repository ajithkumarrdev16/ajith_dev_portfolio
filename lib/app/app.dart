import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../core/di/service_locator.dart';
import '../core/theme/app_theme.dart';
import '../features/contact/presentation/cubit/contact_cubit.dart';
import '../features/projects/presentation/cubit/projects_cubit.dart';
import '../features/skills/presentation/cubit/skills_cubit.dart';
import 'router.dart';

/// Root Ivory Editorial portfolio application widget.
class PortfolioApp extends StatefulWidget {
  const PortfolioApp({super.key});

  @override
  State<PortfolioApp> createState() => _PortfolioAppState();
}

class _PortfolioAppState extends State<PortfolioApp> {
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _router = AppRouter.createRouter();
  }

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<SkillsCubit>(create: (_) => sl<SkillsCubit>()),
        BlocProvider<ProjectsCubit>(
          lazy: false,
          create: (_) => sl<ProjectsCubit>(),
        ),
        BlocProvider<ContactCubit>(create: (_) => sl<ContactCubit>()),
      ],
      child: MaterialApp.router(
        title: 'Ajith Kumar R — Flutter Developer',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.ivoryEditorial,
        routerConfig: _router,
      ),
    );
  }
}
