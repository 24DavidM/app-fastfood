import 'package:equatable/equatable.dart';
import '../../domain/entities/user_entity.dart';

abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthAuthenticated extends AuthState {
  final UserEntity user;

  const AuthAuthenticated(this.user);

  @override
  List<Object> get props => [user];
}

class AuthUnauthenticated extends AuthState {}

class AuthError extends AuthState {
  final String message;

  const AuthError(this.message);

  @override
  List<Object> get props => [message];
}

class PasswordResetSent extends AuthState {
  final String message;

  const PasswordResetSent(this.message);

  @override
  List<Object> get props => [message];
}

class RegistrationPendingConfirmation extends AuthState {
  final String message;

  const RegistrationPendingConfirmation(this.message);

  @override
  List<Object> get props => [message];
}


// 👉 En general, estos archivos representan el sistema de autenticación de la app usando el patrón BLoC, donde la UI envía eventos y recibe estados para manejar el flujo de login, registro y sesión del usuario