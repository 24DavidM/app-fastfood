class ApiConstants {
  // Esta URL será obtenida dinámicamente desde Vercel
  static String? _supabaseUrl;
  static String? _supabaseAnonKey;

  // URL del endpoint de Vercel para obtener configuración
  // Actualizada al dominio desplegado en Vercel
  static const String vercelConfigUrl =
      'https://loginfood.vercel.app/api/config';

  // Getters
  static String get supabaseUrl => _supabaseUrl ?? '';
  static String get supabaseAnonKey => _supabaseAnonKey ?? '';

  // Setters
  static void setSupabaseConfig(String url, String key) {
    _supabaseUrl = url;
    _supabaseAnonKey = key;
  }

  // Tabla de Supabase
  static const String productsTable = 'products';
  static const String categoriesTable = 'categories';
  static const String ordersTable = 'orders';
  static const String orderItemsTable = 'order_items';
}
