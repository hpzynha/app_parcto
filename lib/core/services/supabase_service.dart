import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  static const _url     = String.fromEnvironment('SUPABASE_URL');
  static const _anonKey = String.fromEnvironment('SUPABASE_ANON_KEY');

  static SupabaseClient get client => Supabase.instance.client;

  static Future<void> initialize() async {
    debugPrint('SUPABASE_URL = $_url');
    debugPrint('ANON_KEY set = ${_anonKey.isNotEmpty}');

    if (_url.isEmpty || _anonKey.isEmpty) {
      throw Exception(
        'SUPABASE_URL ou SUPABASE_ANON_KEY não foram passados.\n'
        'Rode com: flutter run --dart-define=SUPABASE_URL=... --dart-define=SUPABASE_ANON_KEY=...',
      );
    }

    await Supabase.initialize(url: _url, anonKey: _anonKey);
  }

  static String get edgeFunctionBase => '$_url/functions/v1';

  static Future<Map<String, String>> get authHeaders async {
    final session = client.auth.currentSession;
    return {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer ${session?.accessToken ?? ''}',
    };
  }
}
