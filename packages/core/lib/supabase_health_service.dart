import 'package:monorepo_models/models.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'supabase_config.dart';

class SupabaseHealthService {
  const SupabaseHealthService();

  Future<HealthCheckModel> fetchLatest() async {
    if (!SupabaseConfig.isConfigured) {
      return mockResponse;
    }

    try {
      final response = await Supabase.instance.client
          .from('app_health_checks')
          .select()
          .order('created_at', ascending: false)
          .limit(1)
          .maybeSingle();

      if (response == null) {
        return mockResponse;
      }

      return HealthCheckModel.fromJson(response);
    } on Object {
      return mockResponse;
    }
  }

  static HealthCheckModel get mockResponse => HealthCheckModel(
    id: 'mock-0001',
    status: 'mock',
    message: 'Supabase keys are not configured. This is a safe fallback.',
    createdAt: DateTime.now().toUtc(),
  );
}
