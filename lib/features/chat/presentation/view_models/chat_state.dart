import '../../data/models/user_model.dart';

abstract class ChatState {}

class ChatInitial extends ChatState {}

class ChatUsersLoading extends ChatState {}

class ChatUsersLoaded extends ChatState {
  final List<UserModel> users;
  ChatUsersLoaded(this.users);
}

class ChatError extends ChatState {
  final String message;
  ChatError(this.message);
}
