import 'package:flutter/material.dart';
import 'package:fundora/app/route/route_constants.dart';
import 'package:fundora/core/managers/color_manager.dart';
import 'package:fundora/feature/auth/domain/entities/login_request.dart';
import 'package:fundora/feature/auth/presentation/provider/auth_provider.dart';
import 'package:fundora/feature/auth/presentation/widgets/auth_header.dart';
import 'package:fundora/feature/auth/presentation/widgets/auth_text_field.dart';
import 'package:fundora/feature/widgets/custom_button.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatefulWidget {
  const new({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final GlobalKey<FormState> key = GlobalKey<FormState>();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background1,
      body: context.watch<AuthProvider>().isLoading
          ? Center(child: CircularProgressIndicator(color: AppColors.primary))
          :  SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: key,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 24),
                const AuthHeader(
                  title: 'Welcome back',
                  subtitle: 'Log in to manage your income and allocations.',
                ),
                const SizedBox(height: 32),
                AuthTextField(
                  label: 'Email',
                  hintText: 'Enter your email',
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Required";
                    }
                    if (!value.contains("@")) {
                      return "@ missing";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                AuthTextField(
                  label: 'Password',
                  hintText: 'Enter your password',
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Required";
                    }
                    if (value.length < 4) {
                      return "Must have at least 5 characters";
                    }
                    return null;
                  },
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        _obscurePassword = !_obscurePassword;
                      });
                    },
                    icon: Icon(
                      _obscurePassword
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: AppColors.grey,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {},
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: Text(
                      'Forgot password?',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                CustomButton(
                  text: 'Login',
                  paddingHorizontal: 0,
                  onPressed: () async {
                    if (!key.currentState!.validate()) {
                      print("not validated");
                      return;
                    }
                    final loggedIn = await context
                        .read<AuthProvider>()
                        .userLogin(
                          LoginRequest(
                            email: _emailController.text.trim(),
                            password: _passwordController.text,
                          ),
                        );

                    if (!context.mounted) return;

                    if (loggedIn != null) {
                      context.go(RouteConstants.home);
                    }
                  },
                ),
                const SizedBox(height: 24),
                Align(
                  alignment: Alignment.center,
                  child: IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.fingerprint, size: 50),
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't have an account? ",
                      style: TextStyle(fontSize: 13, color: AppColors.grey),
                    ),
                    GestureDetector(
                      onTap: () => context.go(RouteConstants.register),
                      child: Text(
                        'Register',
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
