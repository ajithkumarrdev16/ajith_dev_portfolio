import 'package:flutter/material.dart';

import '../widgets/cinematic_hero_section.dart';
import '../widgets/editorial_profile_showcase.dart';

/// Home screen combining a full-screen cinematic video hero with Ivory Editorial sections.
class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    this.enableHeroVideo = true,
  });

  final bool enableHeroVideo;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _editorialKey = GlobalKey();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToEditorial() {
    final targetContext = _editorialKey.currentContext;
    if (targetContext == null) return;
    Scrollable.ensureVisible(
      targetContext,
      duration: const Duration(milliseconds: 520),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      controller: _scrollController,
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CinematicHeroSection(
            onScrollDown: _scrollToEditorial,
            enableVideo: widget.enableHeroVideo,
          ),
          KeyedSubtree(
            key: _editorialKey,
            child: const EditorialProfileShowcase(),
          ),
        ],
      ),
    );
  }
}
