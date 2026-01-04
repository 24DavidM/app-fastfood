import 'core/constants/api_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'core/theme/app_theme.dart';
import 'core/utils/config_loader.dart';
import 'core/network/supabase_client.dart';
import 'core/di/injection_container.dart' as di;
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/auth/presentation/bloc/auth_event.dart';
import 'features/cart/presentation/bloc/cart_bloc.dart';
import 'features/crud/presentation/bloc/product_bloc.dart';
import 'features/crud/presentation/pages/product_list_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Load local .env (if present) so we have local Supabase creds for dev
  try {
    await dotenv.load(fileName: '.env');
    final url = dotenv.env['SUPABASE_URL'];
    final key = dotenv.env['SUPABASE_ANON_KEY'];
    if (url != null && key != null && url.isNotEmpty && key.isNotEmpty) {
      ApiConstants.setSupabaseConfig(url, key);
      print('✅ Supabase config loaded from .env');
    }
  } catch (e) {
    print('⚠️ .env not loaded or missing: $e');
  }

  // Cargar configuración desde Vercel
  try {
    await ConfigLoader.loadConfig();
    print('✅ Configuración cargada desde Vercel');
  } catch (e) {
    print('❌ Error al cargar configuración: $e');
    // No sobrescribimos la configuración local cargada desde .env.
    // Si no cargaste .env, añade manualmente las credenciales o actualiza
    // `lib/core/constants/api_constants.dart` con tu endpoint.
  }

  // Inicializar Supabase
  try {
    await SupabaseClientHelper.initialize();
    print('✅ Supabase inicializado');
  } catch (e) {
    print('❌ Error al inicializar Supabase: $e');
  }

  // Inicializar inyección de dependencias
  await di.init();
  print('✅ Inyección de dependencias inicializada');

  runApp(const FastFoodApp());
}

class FastFoodApp extends StatelessWidget {
  const FastFoodApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(
          create: (_) => di.sl<AuthBloc>()..add(CheckAuthStatusEvent()),
        ),
        BlocProvider<ProductBloc>(create: (_) => di.sl<ProductBloc>()),
        BlocProvider<CartBloc>(create: (_) => CartBloc()),
      ],
      child: MaterialApp(
        title: 'Fast Food App',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const ProductListPage(), // Siempre mostrar lista de productos
      ),
    );
  }
}
