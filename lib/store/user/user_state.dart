part of 'user_bloc.dart';

abstract class UserState extends Equatable {
  @override
  List<Object?> get props => [];
}

class UserInitial extends UserState {}

class UserLoggedIn extends UserState {
  final User user;
  UserLoggedIn({required this.user});
  @override
  List<Object?> get props => [user];
}