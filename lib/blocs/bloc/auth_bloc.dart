import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:meta/meta.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    on<loginEvent>((event, emit) async {
      emit(LoginLoading());
      try {
        await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: event.email,
          password: event.password,
        );
        emit(LoginSuccess());
      } on FirebaseAuthException catch (e) {
        if (e.code == 'user-not-found') {
          emit(LoginFailure(errMess: 'No user found for this email.'));
        } else if (e.code == 'wrong-password') {
          emit(LoginFailure(errMess: 'Incorrect password. Please try again.'));
        } else {
          emit(
            LoginFailure(errMess: 'Authentication failed. Please try again.'),
          );
        }
      } catch (e) {
        emit(LoginFailure(errMess: 'Something went wrong. Please try again.'));
      }
    });
  }
}
