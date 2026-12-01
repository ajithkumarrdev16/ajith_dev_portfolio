import 'package:web/web.dart' as web;

/// Web implementation triggering an immediate PDF file download in browser.
Future<bool> triggerResumeDownload({
  required String url,
  required String fileName,
}) async {
  final anchor = web.HTMLAnchorElement()
    ..href = url
    ..download = fileName
    ..rel = 'noopener noreferrer'
    ..style.display = 'none';

  web.document.body?.append(anchor);
  anchor.click();
  anchor.remove();
  return true;
}
