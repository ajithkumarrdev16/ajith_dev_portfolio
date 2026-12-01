import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../config/portfolio_config.dart';
import '../constants/app_radius.dart';
import '../constants/app_spacing.dart';
import '../di/service_locator.dart';
import '../extensions/context_extensions.dart';
import '../services/firebase_service.dart';
import '../services/url_launcher_service.dart';
import '../typography/app_typography.dart';
import 'resume_downloader.dart';

/// Shared UI actions for email, phone, LinkedIn, GitHub, Resume, and store links.
abstract final class PortfolioActions {
  static Future<void> openEmail(
    BuildContext context, {
    String? subject,
    String? body,
  }) async {
    final failure = await sl<UrlLauncherService>().sendEmail(
      toEmail: PortfolioConfig.profile.email,
      subject:
          subject ?? 'Flutter Inquiry — ${PortfolioConfig.profile.fullName}',
      body: body,
    );
    sl<FirebaseService>().logEvent('tap_email');
    if (failure != null && context.mounted) {
      await Clipboard.setData(
        ClipboardData(text: PortfolioConfig.profile.email),
      );
      if (context.mounted) {
        showNotice(
          context,
          'Email copied to clipboard (${PortfolioConfig.profile.email}).',
        );
      }
    }
  }

  static Future<void> callPhone(BuildContext context) async {
    final failure =
        await sl<UrlLauncherService>().callPhone(PortfolioConfig.profile.phone);
    sl<FirebaseService>().logEvent('tap_phone');
    if (failure != null && context.mounted) {
      await Clipboard.setData(
        ClipboardData(text: PortfolioConfig.profile.phone),
      );
      if (context.mounted) {
        showNotice(
          context,
          'Phone copied to clipboard (${PortfolioConfig.profile.phone}).',
        );
      }
    }
  }

  static Future<void> openLinkedIn(BuildContext context) async {
    sl<FirebaseService>().logEvent('tap_linkedin');
    final failure = await sl<UrlLauncherService>()
        .openExternalUrl(PortfolioConfig.profile.linkedInUrl);
    if (failure != null && context.mounted) {
      showNotice(context, failure.message);
    }
  }

  static Future<void> openGitHub(BuildContext context) async {
    sl<FirebaseService>().logEvent('tap_github');
    final url = PortfolioConfig.profile.githubUrl.trim();
    if (url.isEmpty) return;
    final failure = await sl<UrlLauncherService>().openExternalUrl(url);
    if (failure != null && context.mounted) {
      showNotice(context, failure.message);
    }
  }

  static Future<void> openStoreUrl(
    BuildContext context, {
    required String url,
    required String storeName,
    required String projectTitle,
  }) async {
    sl<FirebaseService>().logEvent(
      'tap_store_link',
      parameters: {'store': storeName, 'project': projectTitle},
    );
    final failure = await sl<UrlLauncherService>().openExternalUrl(url);
    if (failure != null && context.mounted) {
      showNotice(context, failure.message);
    }
  }

  static Future<void> openOrPreviewResume(BuildContext context) async {
    sl<FirebaseService>().logEvent('download_resume');

    const profile = PortfolioConfig.profile;
    final downloadUrl = kIsWeb
        ? Uri.base.resolve(profile.resumeRelativePath).toString()
        : profile.resumeUrl.trim();

    if (downloadUrl.isNotEmpty) {
      final triggered = await triggerResumeDownload(
        url: downloadUrl,
        fileName: profile.resumeFileName,
      );
      if (triggered) {
        if (context.mounted) {
          showNotice(context, 'Downloading ${profile.resumeFileName}...');
        }
        return;
      }
    }

    if (!context.mounted) return;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const _EditorialResumeSheet(),
    );
  }

  static void showNotice(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          duration: const Duration(seconds: 3),
        ),
      );
  }
}

class _EditorialResumeSheet extends StatelessWidget {
  const _EditorialResumeSheet();

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    const profile = PortfolioConfig.profile;
    const education = PortfolioConfig.education;

    return Container(
      margin: const EdgeInsets.all(AppSpacing.md),
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: palette.card,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: palette.border),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 36,
                height: 3,
                color: palette.border,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              'CURRICULUM VITAE',
              style: AppTypography.label(
                color: palette.primaryAccent,
                size: 11,
                letterSpacing: 1.4,
              ),
            ),
            const SizedBox(height: 4),
            Text(profile.fullName, style: context.textTheme.headlineSmall),
            const SizedBox(height: 4),
            Text(
              '${profile.role} • ${profile.experienceLabel} • ${profile.locationFull}',
              style: context.textTheme.bodySmall,
            ),
            const SizedBox(height: AppSpacing.md),
            Divider(color: palette.border),
            const SizedBox(height: AppSpacing.md),
            Text(profile.aboutParagraphs.first, style: context.textTheme.bodyMedium),
            const SizedBox(height: AppSpacing.md),
            Text('Current Role', style: context.textTheme.titleSmall),
            const SizedBox(height: 2),
            Text(
              '${PortfolioConfig.experiences.first.role} — ${PortfolioConfig.experiences.first.company} (${PortfolioConfig.experiences.first.period})',
              style: context.textTheme.bodySmall,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text('Education', style: context.textTheme.titleSmall),
            const SizedBox(height: 2),
            Text(
              '${education.degree}, ${education.institution} (${education.duration}) • ${education.percentage}',
              style: context.textTheme.bodySmall,
            ),
            const SizedBox(height: AppSpacing.lg),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () {
                  Navigator.of(context).pop();
                  PortfolioActions.openEmail(
                    context,
                    subject: 'Requesting Resume PDF — ${profile.fullName}',
                  );
                },
                icon: const Icon(Icons.mail_outline_rounded, size: 18),
                label: const Text('Request Full PDF via Email'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
