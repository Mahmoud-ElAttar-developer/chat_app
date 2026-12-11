import 'package:chat_app/core/theme/app_colors.dart';
import 'package:chat_app/core/utils/service_locator.dart';
import 'package:chat_app/core/widgets/custom_auth_button.dart';
import 'package:chat_app/features/auth/data/repos/auth_repo.dart';
import 'package:chat_app/features/auth/presentation/view_models/auth_cubit.dart';
import 'package:chat_app/features/auth/presentation/view_models/auth_state.dart';
import 'package:chat_app/features/auth/presentation/views/register_view.dart';
import 'package:chat_app/features/chat/presentation/views/chat_view.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AuthCubit(getIt.get<AuthRepo>()),
      child: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthSuccess) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => ChatView()),
            );
          } else if (state is AuthFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message), backgroundColor: AppColors.red),
            );
          }
        },
        builder: (context, state) {
          final cubit = context.read<AuthCubit>();

          return Scaffold(
            backgroundColor: AppColors.white,
            body: Padding(
              padding: const EdgeInsets.all(15),
              child: Center(
                child: SingleChildScrollView(
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const CircleAvatar(
                          radius: 50,
                          backgroundImage: AssetImage('assets/images.png'),
                        ),
                        const SizedBox(height: 15),
                        const Text(
                          'Login to your account',
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                        ),
                        const SizedBox(height: 20),
                        TextFormField(
                          controller: _emailController,
                          validator: (value) =>
                              (value == null || !value.contains('@')) ? 'Enter a valid email' : null,
                          decoration: const InputDecoration(
                            prefixIcon: Icon(Icons.email),
                            label: Text('Email'),
                          ),
                        ),
                        const SizedBox(height: 10),
                        TextFormField(
                          controller: _passwordController,
                          obscureText: cubit.isPasswordHidden,
                          validator: (value) =>
                              (value == null || value.length < 6) ? 'Min 6 characters' : null,
                          decoration: InputDecoration(
                            prefixIcon: const Icon(Icons.lock),
                            suffixIcon: IconButton(
                              onPressed: cubit.togglePasswordVisibility,
                              icon: Icon(
                                cubit.isPasswordHidden ? Icons.visibility_off : Icons.visibility,
                              ),
                            ),
                            label: const Text('Password'),
                          ),
                        ),
                        const SizedBox(height: 15),
                        CustomAuthButton(
                          label: 'Login',

                          isLoading: state is AuthLoading,
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              cubit.login(
                                email: _emailController.text.trim(),
                                password: _passwordController.text.trim(),
                              );
                            }
                          },
                        ),
                        const SizedBox(height: 15),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text("Don't have an account? "),
                            TextButton(
                              onPressed: () {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(builder: (_) => const RegisterView()),
                                );
                              },
                              child: const Text('Create one',
                                  style: TextStyle(color: AppColors.black)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
