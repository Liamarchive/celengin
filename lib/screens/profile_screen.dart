import 'package:flutter/material.dart';

import '../data/categories.dart';
import '../services/api_service.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../utils/format.dart';
import '../widgets/primary_button.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late final TextEditingController _usernameC;
  late final TextEditingController _fullNameC;
  late final TextEditingController _emailC;
  late final TextEditingController _dobC;
  late final TextEditingController _genderC;
  late final TextEditingController _phoneC;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    final user = AppState.instance.currentUser!;
    _usernameC = TextEditingController(text: user.username);
    _fullNameC = TextEditingController(text: user.fullName);
    _emailC = TextEditingController(text: user.email);
    _dobC = TextEditingController(text: user.dateOfBirth);
    _genderC = TextEditingController(text: user.gender);
    _phoneC = TextEditingController(text: user.phone);
  }

  @override
  void dispose() {
    _usernameC.dispose();
    _fullNameC.dispose();
    _emailC.dispose();
    _dobC.dispose();
    _genderC.dispose();
    _phoneC.dispose();
    super.dispose();
  }

  Future<String?> _pickDob() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: parseDateLong(_dobC.text) ?? DateTime(2005, 1, 1),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );
    return picked == null ? null : formatDateLong(picked);
  }

  /// Dialog pilihan gender.
  Future<String?> _pickGender() {
    return showDialog<String>(
      context: context,
      builder: (dialogContext) => SimpleDialog(
        title: const Text('Select gender', style: TextStyle(fontSize: 16)),
        children: genderOptions
            .map(
              (g) => SimpleDialogOption(
                onPressed: () => Navigator.pop(dialogContext, g),
                child: Text(
                  g,
                  style: TextStyle(
                    fontWeight: g == _genderC.text
                        ? FontWeight.bold
                        : FontWeight.normal,
                    color: g == _genderC.text ? AppColors.primary : null,
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }

  Future<void> _save() async {
    if (_isSaving) return;

    if (_fullNameC.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Full name cannot be empty')),
      );
      return;
    }

    FocusScope.of(context).unfocus();
    setState(() => _isSaving = true);

    try {
      await AppState.instance.updateProfile(
        AppState.instance.currentUser!.copyWith(
          fullName: _fullNameC.text.trim(),
          email: _emailC.text.trim(),
          dateOfBirth: _dobC.text.trim(),
          gender: _genderC.text.trim(),
          phone: _phoneC.text.trim(),
        ),
      );
      if (!mounted) return;
      setState(() {}); // refresh avatar
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profile updated')),
      );
    } on ApiException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message)),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to update profile')),
      );
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  Future<void> _logout() async {
    await AppState.instance.logout();
    if (!mounted) return;
    Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false, // padding bawah diatur di ListView (ada nav bar)
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          24,
          16,
          24,
          24 + AppLayout.bottomNavHeight,
        ),
        children: [
          const Center(
            child: Text(
              'Profile',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 20),
          Center(
            child: _Avatar(name: AppState.instance.currentUser?.fullName ?? ''),
          ),
          const SizedBox(height: 24),
          _ProfileField(
            label: 'Username',
            controller: _usernameC,
            editable: false,
          ),
          _ProfileField(label: 'Full Name', controller: _fullNameC),
          _ProfileField(
            label: 'Email',
            controller: _emailC,
            keyboardType: TextInputType.emailAddress,
          ),
          _ProfileField(
            label: 'Date of Birth',
            controller: _dobC,
            picker: _pickDob,
          ),
          _ProfileField(
            label: 'Gender',
            controller: _genderC,
            picker: _pickGender,
          ),
          _ProfileField(
            label: 'Phone',
            controller: _phoneC,
            keyboardType: TextInputType.phone,
          ),
          const SizedBox(height: 28),
          IgnorePointer(
            ignoring: _isSaving,
            child: PrimaryButton(
              text: _isSaving ? 'SAVING...' : 'SAVE CHANGES',
              onPressed: () {
                _save();
              },
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 46,
            child: OutlinedButton(
              onPressed: _isSaving ? null : _logout,
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.red,
                side: const BorderSide(color: Colors.red),
                shape: const StadiumBorder(),
              ),
              child: const Text(
                'LOGOUT',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Avatar bulat dengan huruf pertama nama.
class _Avatar extends StatelessWidget {
  final String name;

  const _Avatar({required this.name});

  @override
  Widget build(BuildContext context) {
    final trimmed = name.trim();
    final initial = trimmed.isEmpty ? '?' : trimmed[0].toUpperCase();

    return Stack(
      children: [
        CircleAvatar(
          radius: 44,
          backgroundColor: AppColors.primary,
          child: Text(
            initial,
            style: const TextStyle(
              fontSize: 34,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Positioned(
          right: 0,
          bottom: 0,
          child: Container(
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.primary),
            ),
            child: const Icon(Icons.edit, size: 13, color: AppColors.primary),
          ),
        ),
      ],
    );
  }
}

/// Satu baris data profile.
class _ProfileField extends StatefulWidget {
  final String label;
  final TextEditingController controller;
  final bool editable;
  final TextInputType? keyboardType;
  final Future<String?> Function()? picker;

  const _ProfileField({
    required this.label,
    required this.controller,
    this.editable = true,
    this.keyboardType,
    this.picker,
  });

  @override
  State<_ProfileField> createState() => _ProfileFieldState();
}

class _ProfileFieldState extends State<_ProfileField> {
  final _focusNode = FocusNode();
  bool _editing = false;

  bool get _usesPicker => widget.picker != null;

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  void _toggleEditing() {
    setState(() => _editing = !_editing);
    if (_editing) {
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => _focusNode.requestFocus(),
      );
    } else {
      _focusNode.unfocus();
    }
  }

  Future<void> _pick() async {
    final value = await widget.picker!();
    if (value != null && mounted) {
      setState(() => widget.controller.text = value);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.label,
            style: const TextStyle(fontSize: 10, color: AppColors.primary),
          ),
          TextField(
            controller: widget.controller,
            focusNode: _focusNode,
            readOnly: _usesPicker || !_editing,
            onTap: _usesPicker ? _pick : null,
            keyboardType: widget.keyboardType,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: widget.editable ? AppColors.primary : Colors.grey.shade600,
            ),
            decoration: InputDecoration(
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(vertical: 8),
              enabledBorder: const UnderlineInputBorder(
                borderSide: BorderSide(color: AppColors.primary),
              ),
              focusedBorder: const UnderlineInputBorder(
                borderSide: BorderSide(color: AppColors.primary, width: 2),
              ),
              suffixIcon: widget.editable
                  ? IconButton(
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                      iconSize: 16,
                      icon: Icon(
                        _usesPicker
                            ? Icons.edit_outlined
                            : (_editing ? Icons.check : Icons.edit_outlined),
                      ),
                      onPressed: _usesPicker ? _pick : _toggleEditing,
                    )
                  : null,
            ),
          ),
        ],
      ),
    );
  }
}