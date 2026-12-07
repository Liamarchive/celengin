import 'package:flutter/material.dart';

import '../models/user_model.dart';
import '../services/api_service.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../utils/format.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/primary_button.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameC = TextEditingController();
  final _fullNameC = TextEditingController();
  final _emailC = TextEditingController();
  final _dobC = TextEditingController();
  final _phoneC = TextEditingController();
  final _passwordC = TextEditingController();
  final _confirmC = TextEditingController();
  String? _gender;
  bool _isSubmitting = false;

  static const _border = Color(0xFF444444);

  @override
  void dispose() {
    _usernameC.dispose();
    _fullNameC.dispose();
    _emailC.dispose();
    _dobC.dispose();
    _phoneC.dispose();
    _passwordC.dispose();
    _confirmC.dispose();
    super.dispose();
  }

  String? _required(String? v) =>
      (v == null || v.trim().isEmpty) ? 'This field is required' : null;

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2005, 1, 1),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      _dobC.text = formatDateLong(picked);
    }
  }

  Future<void> _register() async {
    if (!_formKey.currentState!.validate() || _isSubmitting) return;

    setState(() => _isSubmitting = true);
    try {
      await AppState.instance.register(
        UserModel(
          username: _usernameC.text.trim(),
          password: _passwordC.text,
          fullName: _fullNameC.text.trim(),
          email: _emailC.text.trim(),
          dateOfBirth: _dobC.text.trim(),
          gender: UserModel.toDbGender(_gender!),
          phone: _phoneC.text.trim(),
        ),
      );

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Registration successful, please login')),
      );
      Navigator.pushReplacementNamed(context, '/login');
    } on ApiException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message)),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Terjadi kesalahan saat registrasi')),
      );
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const Text(
                  'Register',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 28),
                CustomTextField(
                  controller: _usernameC,
                  hint: 'Username',
                  icon: Icons.person_outline,
                  borderColor: _border,
                  validator: _required,
                ),
                const SizedBox(height: 12),
                CustomTextField(
                  controller: _fullNameC,
                  hint: 'Full Name',
                  icon: Icons.badge_outlined,
                  borderColor: _border,
                  validator: _required,
                ),
                const SizedBox(height: 12),
                CustomTextField(
                  controller: _emailC,
                  hint: 'Email',
                  icon: Icons.email_outlined,
                  borderColor: _border,
                  keyboardType: TextInputType.emailAddress,
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) {
                      return 'Email is required';
                    }
                    if (!v.contains('@') || !v.contains('.')) {
                      return 'Invalid email';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                CustomTextField(
                  controller: _dobC,
                  hint: 'Date of Birth',
                  icon: Icons.calendar_today_outlined,
                  borderColor: _border,
                  readOnly: true,
                  onTap: _pickDate,
                  validator: _required,
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  isExpanded: true,
                  decoration: AppTheme.inputDecoration(
                    hint: 'Gender',
                    icon: Icons.wc_outlined,
                    borderColor: _border,
                  ).copyWith(hintText: ''),
                  hint: Text(
                    'Gender',
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                  ),
                  style: const TextStyle(fontSize: 13, color: Colors.black87),
                  items: const [
                    DropdownMenuItem(
                      value: 'Male',
                      child: Text('Male'),
                    ),
                    DropdownMenuItem(
                      value: 'Female',
                      child: Text('Female'),
                    ),
                  ],
                  onChanged: (v) => setState(() => _gender = v),
                  validator: (v) => v == null ? 'Please select gender' : null,
                ),
                const SizedBox(height: 12),
                CustomTextField(
                  controller: _phoneC,
                  hint: 'Phone',
                  icon: Icons.phone_outlined,
                  borderColor: _border,
                  keyboardType: TextInputType.phone,
                  validator: _required,
                ),
                const SizedBox(height: 12),
                CustomTextField(
                  controller: _passwordC,
                  hint: 'Password',
                  icon: Icons.lock_outline,
                  borderColor: _border,
                  isPassword: true,
                  validator: (v) {
                    if (v == null || v.isEmpty) return 'Password is required';
                    if (v.length < 6) return 'Minimum 6 characters';
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                CustomTextField(
                  controller: _confirmC,
                  hint: 'Confirm Password',
                  icon: Icons.lock_outline,
                  borderColor: _border,
                  isPassword: true,
                  validator: (v) =>
                      v != _passwordC.text ? 'Passwords do not match' : null,
                ),
                const SizedBox(height: 24),
                IgnorePointer(
                  ignoring: _isSubmitting,
                  child: PrimaryButton(
                    text: _isSubmitting ? 'LOADING...' : 'REGISTER',
                    onPressed: () {
                      _register();
                    },
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Have account? ',
                      style: TextStyle(fontSize: 11),
                    ),
                    GestureDetector(
                      onTap: () =>
                          Navigator.pushReplacementNamed(context, '/login'),
                      child: const Text(
                        'Sign In',
                        style: TextStyle(fontSize: 11, color: AppColors.link),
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