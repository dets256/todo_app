import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final supabase = Supabase.instance.client;

  AuthCubit() : super(AuthState());

  Future<void> login(String email, String password) async {
    emit(state.copyWith(status: AuthStatus.loading));

    try {
      await supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );

      emit(state.copyWith(status: AuthStatus.authenticated));
    } catch (e) {
      print(e);
      emit(state.copyWith(
        status: AuthStatus.error,
        errorMessage: e.toString(),
      ));
    }
  }

  Future<void> register(String email, String password) async {
    emit(state.copyWith(status: AuthStatus.loading));

    try {
      await supabase.auth.signUp(
        email: email,
        password: password,
      );

      emit(state.copyWith(status: AuthStatus.authenticated));
    } catch (e) {
      print(e);
      emit(state.copyWith(
        status: AuthStatus.error,
        errorMessage: e.toString(),
      ));
    }
  }

  void logout() async {
    await supabase.auth.signOut();
    emit(state.copyWith(status: AuthStatus.unauthenticated));
  }
}