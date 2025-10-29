import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseConfig {
  static const String supabaseUrl = 'https://ffpfymppbmzrggvzvvys.supabase.co';
  static const String supabaseAnonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImZmcGZ5bXBwYm16cmdndnp2dnlzIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjE2MjY4OTYsImV4cCI6MjA3NzIwMjg5Nn0.ZrP4y6ldXSqxWHpba7Qf2ttVe7HQbV-BVJkadsbaex4';

  static Future<void> initialize() async {
    await Supabase.initialize(
      url: supabaseUrl,
      anonKey: supabaseAnonKey,
    );
  }

  static SupabaseClient get client => Supabase.instance.client;
}