import 'package:url_launcher/url_launcher.dart';

import '../error/failures.dart';

/// Safe wrapper around `url_launcher` for external web, mail, and dialer links.
class UrlLauncherService {
  /// Launches an HTTP/HTTPS URL in an external browser or app.
  Future<LaunchFailure?> openExternalUrl(String rawUrl) async {
    final trimmed = rawUrl.trim();
    if (trimmed.isEmpty) {
      return const LaunchFailure('URL is not configured yet.');
    }

    final uri = Uri.tryParse(trimmed);
    if (uri == null || !uri.hasScheme) {
      return const LaunchFailure('Invalid URL format.');
    }

    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched) {
        return const LaunchFailure('Could not open the link on this device.');
      }
      return null;
    } catch (_) {
      return const LaunchFailure('Unable to open external link.');
    }
  }

  /// Launches the default email app pre-filled with recipient, subject, and body.
  Future<LaunchFailure?> sendEmail({
    required String toEmail,
    String? subject,
    String? body,
  }) async {
    final queryParameters = <String, String>{};
    if (subject != null && subject.trim().isNotEmpty) {
      queryParameters['subject'] = subject.trim();
    }
    if (body != null && body.trim().isNotEmpty) {
      queryParameters['body'] = body.trim();
    }

    final uri = Uri(
      scheme: 'mailto',
      path: toEmail.trim(),
      query: queryParameters.isEmpty ? null : _encodeQuery(queryParameters),
    );

    try {
      final launched = await launchUrl(uri);
      if (!launched) {
        return const LaunchFailure('No email application available.');
      }
      return null;
    } catch (_) {
      return const LaunchFailure('Unable to launch email client.');
    }
  }

  /// Opens the phone dialer with [phoneNumber].
  Future<LaunchFailure?> callPhone(String phoneNumber) async {
    final sanitized = phoneNumber.replaceAll(RegExp(r'[^0-9+]'), '');
    final uri = Uri(scheme: 'tel', path: sanitized);

    try {
      final launched = await launchUrl(uri);
      if (!launched) {
        return const LaunchFailure('Dialer is unavailable on this device.');
      }
      return null;
    } catch (_) {
      return const LaunchFailure('Unable to open phone dialer.');
    }
  }

  String _encodeQuery(Map<String, String> params) {
    return params.entries
        .map(
          (entry) =>
              '${Uri.encodeComponent(entry.key)}=${Uri.encodeComponent(entry.value)}',
        )
        .join('&');
  }
}
