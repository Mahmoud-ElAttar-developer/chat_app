import 'package:chat_app/core/theme/app_colors.dart';
import 'package:chat_app/core/utils/service_locator.dart';
import 'package:chat_app/features/auth/data/repos/auth_repo.dart';
import 'package:chat_app/features/auth/presentation/view_models/auth_cubit.dart';
import 'package:chat_app/features/auth/presentation/view_models/auth_state.dart';
import 'package:chat_app/features/auth/presentation/views/login_view.dart';
import 'package:chat_app/features/chat/data/repos/chat_repo.dart';
import 'package:chat_app/features/chat/presentation/view_models/chat_cubit.dart';
import 'package:chat_app/features/chat/presentation/view_models/chat_state.dart';
import 'package:chat_app/features/chat/presentation/views/messages_view.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChatView extends StatelessWidget {
  const ChatView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
    BlocProvider(create: (_) => ChatCubit(getIt.get<ChatRepo>())..fetchUsers()),
    BlocProvider(create: (_) => AuthCubit(getIt.get<AuthRepo>())),
  ],
      child: BlocListener<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthInitial) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const LoginView()),
            );
          } else if (state is AuthFailure) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        child: Builder(
          builder: (context) {
            return Scaffold(
              backgroundColor: AppColors.primaryPurple,
              appBar: AppBar(
                backgroundColor: AppColors.primaryPurple,
                elevation: 0,
                title: const Text(
                  'Chats',
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.logout, color: AppColors.white),
                    onPressed: () {
                      context.read<AuthCubit>().logout();
                    },
                  ),
                ],
              ),
              body: Container(
                decoration: const BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                ),
                child: BlocBuilder<ChatCubit, ChatState>(
                  builder: (context, state) {
                    if (state is ChatUsersLoading) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (state is ChatError) {
                      return Center(child: Text(state.message));
                    } else if (state is ChatUsersLoaded) {
                      if (state.users.isEmpty) {
                        return const Center(
                          child: Text(
                            'No other users yet. Register a second account to chat!',
                          ),
                        );
                      }
                      return ListView.builder(
                        padding: const EdgeInsets.only(top: 16),
                        itemCount: state.users.length,
                        itemBuilder: (context, index) {
                          final user = state.users[index];
                          return ListTile(
                            leading: CircleAvatar(
                              radius: 26,
                              backgroundColor: AppColors.primaryPurple,
                              child: Text(
                                user.name[0].toUpperCase(),
                                style: const TextStyle(
                                  color: AppColors.white,
                                  fontSize: 20,
                                ),
                              ),
                            ),
                            title: Text(
                              user.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: AppColors.blue,
                              ),
                            ),
                            subtitle: Text(user.email),
                            trailing: const Icon(
                              Icons.chat_bubble_outline,
                              color: AppColors.primaryPurple,
                            ),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => MessagesView(receiver: user),
                                ),
                              );
                            },
                          );
                        },
                      );
                    }
                    return const SizedBox.shrink();
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
