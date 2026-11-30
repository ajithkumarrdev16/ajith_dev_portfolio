import 'dart:async';
import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

/// Secret-free Firebase bootstrapper for Core, Firestore, Analytics & Crashlytics.
///
/// No API keys or service account credentials are embedded in source code:
/// - On Firebase Hosting Web builds, options load automatically from `/__/firebase/init.json`.
/// - Locally, optional `--dart-define` flags can supply Firebase options.
/// - On Android/iOS, native Google Services config files are used when present.
class FirebaseService {
  FirebaseService({http.Client? httpClient})
      : _httpClient = httpClient ?? http.Client();

  final http.Client _httpClient;
  bool _isInitialized = false;

  /// Whether Firebase Core initialized cleanly on this build.
  bool get isConfigured => _isInitialized && Firebase.apps.isNotEmpty;

  /// Attempts to initialize Firebase safely without crashing unconfigured builds.
  Future<void> initialize() async {
    try {
      if (Firebase.apps.isEmpty) {
        final options = await _resolveOptions();
        if (options != null) {
          await Firebase.initializeApp(options: options);
        } else if (!kIsWeb) {
          await Firebase.initializeApp();
        }
      }
      _isInitialized = Firebase.apps.isNotEmpty;

      if (_isInitialized && !kIsWeb) {
        await FirebaseCrashlytics.instance
            .setCrashlyticsCollectionEnabled(!kDebugMode);
        FlutterError.onError =
            FirebaseCrashlytics.instance.recordFlutterFatalError;
        PlatformDispatcher.instance.onError = (error, stack) {
          FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
          return true;
        };
      }
    } catch (error) {
      _isInitialized = false;
      debugPrint('Firebase initialization skipped or incomplete: $error');
    }
  }

  Future<FirebaseOptions?> _resolveOptions() async {
    const apiKey = String.fromEnvironment('FIREBASE_API_KEY');
    const appId = String.fromEnvironment('FIREBASE_APP_ID');
    const senderId = String.fromEnvironment('FIREBASE_MESSAGING_SENDER_ID');
    const projectId = String.fromEnvironment('FIREBASE_PROJECT_ID');
    const authDomain = String.fromEnvironment('FIREBASE_AUTH_DOMAIN');
    const storageBucket = String.fromEnvironment('FIREBASE_STORAGE_BUCKET');

    if (apiKey.isNotEmpty &&
        appId.isNotEmpty &&
        senderId.isNotEmpty &&
        projectId.isNotEmpty) {
      return FirebaseOptions(
        apiKey: apiKey,
        appId: appId,
        messagingSenderId: senderId,
        projectId: projectId,
        authDomain: authDomain.isEmpty ? null : authDomain,
        storageBucket: storageBucket.isEmpty ? null : storageBucket,
      );
    }

    if (kIsWeb) {
      try {
        final uri = Uri.base.resolve('/__/firebase/init.json');
        final response = await _httpClient
            .get(uri)
            .timeout(const Duration(seconds: 2));
        if (response.statusCode == 200) {
          final json = jsonDecode(response.body);
          if (json is Map<String, dynamic>) {
            final webApiKey = json['apiKey'] as String?;
            final webAppId = json['appId'] as String?;
            final webSenderId = json['messagingSenderId'] as String?;
            final webProjectId = json['projectId'] as String?;
            if (webApiKey != null &&
                webAppId != null &&
                webSenderId != null &&
                webProjectId != null) {
              return FirebaseOptions(
                apiKey: webApiKey,
                appId: webAppId,
                messagingSenderId: webSenderId,
                projectId: webProjectId,
                authDomain: json['authDomain'] as String?,
                storageBucket: json['storageBucket'] as String?,
                measurementId: json['measurementId'] as String?,
              );
            }
          }
        }
      } catch (_) {
        // Running on localhost or offline without Firebase Hosting runtime JSON.
      }
    }

    return null;
  }

  /// Exposes [FirebaseFirestore] when Firebase is configured.
  FirebaseFirestore? get firestore {
    if (!isConfigured) return null;
    return FirebaseFirestore.instance;
  }

  /// Logs a portfolio navigation or engagement event when Analytics is active.
  Future<void> logEvent(
    String name, {
    Map<String, Object>? parameters,
  }) async {
    if (!isConfigured) return;
    try {
      await FirebaseAnalytics.instance.logEvent(
        name: name,
        parameters: parameters,
      );
    } catch (error) {
      debugPrint('Firebase Analytics logEvent skipped: $error');
    }
  }

  /// Logs a screen view safely when Analytics is active.
  Future<void> logScreenView(String screenName) async {
    if (!isConfigured) return;
    try {
      await FirebaseAnalytics.instance.logScreenView(screenName: screenName);
    } catch (error) {
      debugPrint('Firebase Analytics logScreenView skipped: $error');
    }
  }

  /// Records non-fatal exceptions to Crashlytics when configured.
  Future<void> recordError(Object error, StackTrace stack) async {
    if (!isConfigured || kIsWeb) return;
    try {
      await FirebaseCrashlytics.instance.recordError(error, stack);
    } catch (_) {
      // Never cascade logging failures.
    }
  }
}
