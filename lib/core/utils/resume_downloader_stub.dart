import '../di/service_locator.dart';
import '../services/url_launcher_service.dart';

/// Fallback non-web downloader opening the hosted PDF URL in external browser.
Future<bool> triggerResumeDownload({
  required String url,
  required String fileName,
}) async {
  final failure = await sl<UrlLauncherService>().openExternalUrl(url);
  return failure == null;
}
