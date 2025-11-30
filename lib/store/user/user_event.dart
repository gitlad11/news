part of 'user_bloc.dart';

abstract class UserEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoginEvent extends UserEvent {
  final User user;
  LoginEvent({required this.user});
  @override
  List<Object?> get props => [user];
}

class LoadUserEvent extends UserEvent {}

class LogoutEvent extends UserEvent {}