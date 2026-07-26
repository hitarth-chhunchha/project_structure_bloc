import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_setup/core/extension/string_extension.dart';
import 'package:project_setup/core/navigation_manager/navigation_manager.dart';
import 'package:project_setup/core/service_locator/service_locator.dart';
import 'package:project_setup/features/auth/cubit/login_cubit.dart';
import 'package:project_setup/features/auth/data/repository/auth_repository.dart';
import 'package:project_setup/features/auth/state/login_state.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginCubit(ServiceLocator.locator<AuthRepository>()),
      child: Scaffold(
        appBar: AppBar(title: const Text("Sign In")),
        body: BlocConsumer<LoginCubit, LoginState>(
          listener: (context, state) {
            if (state is LoginSuccess) {
              "Welcome back, ${state.user.name}!".toast();
              
              // Standard navigation: clear history stack and redirect
              // For demonstration, navigate to a simple dummy dashboard
              navigateToPageAndRemoveAllPage(
                Scaffold(
                  appBar: AppBar(title: const Text("Dashboard")),
                  body: const Center(child: Text("Welcome to the Dashboard!")),
                ),
              );
            } else if (state is LoginError) {
              // Standard warning presentation using the toast() extension
              state.error.message.toast();
            }
          },
          builder: (context, state) {
            return Form(
              key: _formKey,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(
                        labelText: "Email",
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "Email is required";
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _passwordController,
                      obscureText: true,
                      decoration: const InputDecoration(
                        labelText: "Password",
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "Password is required";
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 24),
                    state is LoginLoading
                        ? const CircularProgressIndicator()
                        : SizedBox(
                            width: double.infinity,
                            height: 52,
                            child: ElevatedButton(
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  context.read<LoginCubit>().submitLogin(
                                        email: _emailController.text.trim(),
                                        password: _passwordController.text.trim(),
                                      );
                                }
                              },
                              child: const Text("Sign In"),
                            ),
                          ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
