import 'package:bakery_app/src/shared/widget/app_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:gap/gap.dart';
import 'package:bakery_app/src/shared/constant/color.dart';
import 'package:bakery_app/src/features/auth/presentation/screen/login_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController(); // 🆕 Tambahan
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool _obscurePassword = true;
  final supabase = Supabase.instance.client;

  Future<void> _submit() async {
    if (_formKey.currentState!.validate()) {
      final name = nameController.text.trim();
      final email = emailController.text.trim();
      final password = passwordController.text.trim();
      final confirmPassword = confirmPasswordController.text.trim();

      if (password != confirmPassword) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Password dan confirm password tidak sama")),
        );
        return;
      }

      try {
        final response = await supabase.auth.signUp(
          email: email,
          password: password,
          data: {'display_name': name}, // 🆕 Simpan ke metadata
        );

        if (response.user != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Berhasil daftar! Silakan cek email untuk verifikasi")),
          );

          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const LoginScreen()),
          );
        }
      } on AuthException catch (error) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Gagal daftar: ${error.message}")),
        );
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Terjadi error: $e")),
        );
      }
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
                    "Register",
                    style: theme.textTheme.headlineLarge!.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Gap(20),

                  // 🆕 Field Nama Lengkap
                  Text("Nama Lengkap", style: theme.textTheme.labelLarge),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: nameController,
                    decoration: const InputDecoration(
                      contentPadding:
                          EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                      hintText: "Masukkan nama lengkap",
                      prefixIcon: Padding(
                        padding: EdgeInsets.only(left: 10),
                        child: Icon(TablerIcons.user_filled, color: kColorPrimary),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.elliptical(10, 10)),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Nama tidak boleh kosong';
                      }
                      return null;
                    },
                  ),
                  const Gap(20),

                  // Email
                  Text("Email", style: theme.textTheme.labelLarge),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      contentPadding:
                          EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                      hintText: "mail@example.com",
                      prefixIcon: Padding(
                        padding: EdgeInsets.only(left: 10),
                        child: Icon(TablerIcons.mail_filled, color: kColorPrimary),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.elliptical(10, 10)),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Email tidak boleh kosong';
                      }
                      if (!RegExp(r'\S+@\S+\.\S+').hasMatch(value)) {
                        return 'Format email tidak valid';
                      }
                      return null;
                    },
                  ),
                  const Gap(20),

                  // Password
                  Text("Password", style: theme.textTheme.labelLarge),
                  const Gap(10),
                  TextFormField(
                    controller: passwordController,
                    obscureText: _obscurePassword,
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(
                          vertical: 20, horizontal: 20),
                      hintText: "Your password",
                      prefixIcon: const Padding(
                        padding: EdgeInsets.only(left: 10),
                        child: Icon(TablerIcons.lock_filled, color: kColorPrimary),
                      ),
                      suffixIcon: IconButton(
                        icon: Icon(_obscurePassword
                            ? TablerIcons.eye
                            : TablerIcons.eye_off),
                        onPressed: () =>
                            setState(() => _obscurePassword = !_obscurePassword),
                      ),
                      border: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.elliptical(10, 10)),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Password tidak boleh kosong';
                      }
                      if (value.length < 6) {
                        return 'Password minimal 6 karakter';
                      }
                      return null;
                    },
                  ),
                  const Gap(20),

                  // Confirm Password
                  Text("Confirm Password", style: theme.textTheme.labelLarge),
                  const Gap(10),
                  TextFormField(
                    controller: confirmPasswordController,
                    obscureText: _obscurePassword,
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(
                          vertical: 20, horizontal: 20),
                      hintText: "Your confirm password",
                      prefixIcon: const Padding(
                        padding: EdgeInsets.only(left: 10),
                        child: Icon(TablerIcons.lock_filled, color: kColorPrimary),
                      ),
                      suffixIcon: IconButton(
                        icon: Icon(_obscurePassword
                            ? TablerIcons.eye
                            : TablerIcons.eye_off),
                        onPressed: () =>
                            setState(() => _obscurePassword = !_obscurePassword),
                      ),
                      border: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.elliptical(10, 10)),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Confirm password tidak boleh kosong';
                      }
                      if (value != passwordController.text) {
                        return 'Password tidak sama';
                      }
                      return null;
                    },
                  ),
                  const Gap(20),

                  AppButton(onPressed: _submit, label: "Daftar"),

                  const Divider(height: 40, thickness: 1),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text("Sudah punya akun?", style: theme.textTheme.labelLarge),
                      GestureDetector(
                        onTap: () => Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const LoginScreen()),
                        ),
                        child: Text(
                          " Masuk",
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
