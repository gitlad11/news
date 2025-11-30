import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'user.dart';

part 'user_event.dart';
part 'user_state.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  UserBloc() : super(UserInitial()) {
    on<LoginEvent>((event, emit) async {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('email', event.user.email);
      await prefs.setString('password', event.user.password);

      emit(UserLoggedIn(user: event.user));
    });

    on<LoadUserEvent>((event, emit) async {
      final prefs = await SharedPreferences.getInstance();
      final email = prefs.getString('email');
      final password = prefs.getString('password');

      if (email != null && password != null) {
        emit(UserLoggedIn(user: User(email: email, password: password)));
      } else {
        emit(UserInitial());
      }
    });

    on<LogoutEvent>((event, emit) async {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('email');
      await prefs.remove('password');
      emit(UserInitial());
    });
  }
}