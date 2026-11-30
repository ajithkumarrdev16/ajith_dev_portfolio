import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../features/contact/data/models/contact_inquiry_model.dart';
import '../config/portfolio_config.dart';

/// Secret-free HTTPS form-to-email delivery service delivering contact inquiries
/// directly to the portfolio owner's email inbox without client credentials.
class EmailRelayService {
  EmailRelayService({
    http.Client? httpClient,
    this.endpointOverride,
  }) : _httpClient = httpClient ?? http.Client();

  final http.Client _httpClient;
  final Uri? endpointOverride;

  /// Sends the contact form payload to [PortfolioConfig.profile.email].
  /// Returns `true` when accepted by the mail relay endpoint.
  Future<bool> sendInquiryEmail(ContactInquiryModel inquiry) async {
    final targetEmail = PortfolioConfig.profile.email.trim();
    if (targetEmail.isEmpty) return false;

    final uri = endpointOverride ??
        Uri.parse('https://formsubmit.co/ajax/$targetEmail');

    try {
      final response = await _httpClient
          .post(
            uri,
            headers: const <String, String>{
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
            body: jsonEncode(<String, dynamic>{
              'name': inquiry.name,
              'email': inquiry.email,
              '_replyto': inquiry.email,
              '_subject': '[Portfolio Inquiry] ${inquiry.subject}',
              'message': inquiry.message,
              '_template': 'table',
              '_captcha': 'false',
            }),
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode >= 200 && response.statusCode < 300) {
        final decoded = jsonDecode(response.body);
        if (decoded is Map<String, dynamic>) {
          final success = decoded['success'];
          return success == true || success == 'true';
        }
        return true;
      }
      return false;
    } catch (_) {
      return false;
    }
  }
}
