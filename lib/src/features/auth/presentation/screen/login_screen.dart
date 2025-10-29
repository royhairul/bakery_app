import 'package:bakery_app/src/shared/widget/app_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:bakery_app/src/shared/constant/color.dart';
import 'package:bakery_app/src/features/auth/presentation/screen/register_screen.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool _obscurePassword = true;

  final supabase = Supabase.instance.client;

  // Login dengan email & password
  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    try {
      final response = await supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );

      if (response.user != null) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("Login berhasil!")));
        // Redirect ke halaman home menggunakan GoRouter
        context.pushNamed('home'); // atau GoRouter.of(context).go('/');
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Login gagal, periksa email & password"),
          ),
        );
      }
    } on AuthException catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error: ${e.message}")));
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Terjadi kesalahan: $e")));
    }
  }

  // Login dengan Google
  Future<void> _loginWithGoogle() async {
    try {
      await supabase.auth.signInWithOAuth(OAuthProvider.google);
      // Redirect ke home setelah login sukses
      context.pushNamed('home');
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Login Google gagal: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    TablerIcons.brand_cakephp,
                    size: 40,
                    color: kColorPrimary,
                  ),
                  const Gap(10),
                  Text(
                    "Login",
                    style: theme.textTheme.headlineLarge!.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const Gap(40),

                  AppButton(
                    onPressed: _loginWithGoogle,
                    label: "Login With Google",
                    icon: TablerIcons.brand_google_filled,
                    backgroundColor: Colors.white,
                    foregroundColor: kColorPrimary,
                  ),

                  const Divider(height: 40, thickness: 1),

                  Text("Email", style: theme.textTheme.labelLarge),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      contentPadding: EdgeInsets.symmetric(
                        vertical: 20,
                        horizontal: 20,
                      ),
                      hintText: "mail@example.com",
                      prefixIcon: Padding(
                        padding: EdgeInsets.only(left: 10),
                        child: Icon(
                          TablerIcons.mail_filled,
                          color: kColorPrimary,
                        ),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(
                          Radius.elliptical(10, 10),
                        ),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty)
                        return 'Email tidak boleh kosong';
                      if (!RegExp(r'\S+@\S+\.\S+').hasMatch(value))
                        return 'Format email tidak valid';
                      return null;
                    },
                  ),

                  const Gap(20),

                  Text("Password", style: theme.textTheme.labelLarge),
                  const Gap(10),
                  TextFormField(
                    controller: passwordController,
                    obscureText: _obscurePassword,
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 20,
                        horizontal: 20,
                      ),
                      hintText: "Your password",
                      prefixIcon: const Padding(
                        padding: EdgeInsets.only(left: 10),
                        child: Icon(
                          TablerIcons.lock_filled,
                          color: kColorPrimary,
                        ),
                      ),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword
                              ? TablerIcons.eye
                              : TablerIcons.eye_off,
                        ),
                        onPressed: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        },
                      ),
                      border: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(
                          Radius.elliptical(10, 10),
                        ),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty)
                        return 'Password tidak boleh kosong';
                      return null;
                    },
                  ),

                  const Gap(20),

                  AppButton(onPressed: _submit, label: "Masuk"),

                  const Divider(height: 40, thickness: 1),

                  Row(
                    children: [
                      Text(
                        "Belum punya akun?",
                        style: theme.textTheme.labelLarge,
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const RegisterScreen(),
                            ),
                          );
                        },
                        child: Text(
                          " Daftar",
                          style: theme.textTheme.labelLarge!.copyWith(
                            color: kColorPrimary,
                            fontWeight: FontWeight.bold,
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
      ),
    );
  }
}
