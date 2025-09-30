import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:meta/meta.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());

  Future<void> loginUser({
    required String email,
    required String password,
  }) async {
    emit(LoginLoading());
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      emit(LoginSuccess());
    } on FirebaseAuthException catch (e) {
      print("FirebaseAuthException code: ${e.code}"); // 🔍 Debug

      if (e.code == 'user-not-found') {
        emit(LoginFailure(errMess: 'user-not-found'));
      } else if (e.code == 'wrong-password') {
        emit(LoginFailure(errMess: 'wrong-password'));
      } else {
        emit(LoginFailure(errMess: e.message ?? 'Firebase auth error'));
      }
    } catch (e) {
      print("General error: $e"); // 🔍 Debug
      emit(LoginFailure(errMess: 'something went wrong'));
    }
  }

  Future<void> registerUser({
    required String email,
    required String password,
  }) async {
    emit(RegisterLoading());
    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      emit(RegisterSuccess());
    } on FirebaseAuthException catch (e) {
      if (e.code == 'email-already-in-use') {
        emit(RegisterFailure(errMess: 'Email already in use'));
      } else if (e.code == 'weak-password') {
        emit(RegisterFailure(errMess: 'Weak password'));
      } else {
        emit(RegisterFailure(errMess: e.message ?? 'Auth error'));
      }
    } catch (e) {
      emit(RegisterFailure(errMess: 'Something went wrong'));
    }
  }
}
