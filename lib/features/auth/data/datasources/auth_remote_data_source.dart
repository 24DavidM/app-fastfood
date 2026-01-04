import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/supabase_client.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login(String email, String password);
  Future<UserModel> register(String email, String password, String name);
  Future<void> logout();
  Future<void> resetPassword(String email);
  Future<UserModel?> getCurrentUser();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final SupabaseClient _client = SupabaseClientHelper.client;

  @override
  Future<UserModel> login(String email, String password) async {
    try {
      final response = await _client.auth.signInWithPassword(
        email: email,
        password: password,
      );

      if (response.user == null) {
        throw AppAuthException('Error al iniciar sesión');
      }

      return UserModel.fromJson(response.user!.toJson());
    } on AuthException catch (e) {
      throw AppAuthException(e.message);
    } catch (e) {
      throw AppAuthException('Error inesperado al iniciar sesión: $e');
    }
  }

  @override
  Future<UserModel> register(String email, String password, String name) async {
    try {
      final response = await _client.auth.signUp(
        email: email,
        password: password,
        data: {'name': name},
      );

      if (response.user == null) {
        throw AppAuthException('Error al registrarse');
      }



      return UserModel.fromJson(response.user!.toJson());
    } on AuthException catch (e) {
      throw AppAuthException(e.message);
    } on AppAuthException {
      rethrow; // Re-lanzar sin modificar
    } catch (e) {
      throw AppAuthException(
        'Error inesperado al registrarse: ${e.toString()}',
      );
    }
  }

  @override
  Future<void> logout() async {
    try {
      await _client.auth.signOut();
    } catch (e) {
      throw AppAuthException('Error al cerrar sesión: $e');
    }
  }

  @override
  Future<void> resetPassword(String email) async {
    try {
      await _client.auth.resetPasswordForEmail(
        email,
        redirectTo: 'https://loginfood.vercel.app/reset-password.html',
      );
    } catch (e) {
      throw AppAuthException('Error al restablecer contraseña: $e');
    }
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    try {
      final user = _client.auth.currentUser;
      if (user == null) return null;

      return UserModel.fromJson(user.toJson());
    } catch (e) {
      throw AppAuthException('Error al obtener usuario actual: $e');
    }
  }
}
