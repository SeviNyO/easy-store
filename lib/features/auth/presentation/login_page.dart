import 'package:easy_store/core/service_locator.dart';
import 'package:easy_store/features/auth/presentation/login_view_model.dart';
import 'package:easy_store/features/main/main_page.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const new({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController username = TextEditingController();
  final TextEditingController password = TextEditingController();
  bool isHiddenPassword = true;

  @override
  Widget build(BuildContext context) {
    final LoginViewModel viewModel = getIt<LoginViewModel>();

    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, child) {
        return Scaffold(
          body: SafeArea(
            child: Stack(
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 18,
                  children: [
                    Text(
                      'Welcome back',
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      'Sign in to continue',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: TextField(
                        controller: username,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          hint: Text('Username'),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: TextField(
                        controller: password,
                        obscureText: isHiddenPassword,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          hint: Text('Password'),
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                isHiddenPassword = !isHiddenPassword;
                              });
                            },
                            icon: Icon(
                              isHiddenPassword
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          style: FilledButton.styleFrom(
                            minimumSize: const Size.fromHeight(48),
                          ),
                          onPressed: viewModel.isLoading
                              ? null
                              : () async {
                                  await viewModel.signIn(
                                    username.text,
                                    password.text,
                                  );

                                  if (!context.mounted) {
                                    return;
                                  }

                                  if (viewModel.user != null) {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => MainPage(),
                                      ),
                                    );
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'Welcome: ${viewModel.user!.firstName} ${viewModel.user!.lastName}',
                                        ),
                                      ),
                                    );
                                  }
                                },
                          child: Text('Sign in'),
                        ),
                      ),
                    ),
                    if (viewModel.errorMessage != null)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Text(
                          viewModel.errorMessage!,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.error,
                          ),
                        ),
                      ),
                    Text(
                      'Demo: emilys / emilyspass',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
                if (viewModel.isLoading)
                  Container(
                    color: Theme.of(context).colorScheme.surface.withAlpha(200),
                    child: Center(child: CircularProgressIndicator()),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    username.dispose();
    password.dispose();
    super.dispose();
  }
}
