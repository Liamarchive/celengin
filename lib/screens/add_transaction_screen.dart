import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/categories.dart';
import '../models/transaction_model.dart';
import '../services/api_service.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../utils/format.dart';
import '../utils/rupiah_input_formatter.dart';
import '../widgets/primary_button.dart';
import '../widgets/type_toggle.dart';

class AddTransactionScreen extends StatefulWidget {
  final TransactionModel? transaction;

  const AddTransactionScreen({super.key, this.transaction});

  static Future<void> open(
    BuildContext context, {
    TransactionModel? transaction,
  }) {
    return Navigator.push<void>(
      context,
      MaterialPageRoute(
        builder: (_) => AddTransactionScreen(transaction: transaction),
      ),
    );
  }

  @override
  State<AddTransactionScreen> createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _amountC = TextEditingController();
  final _dateC = TextEditingController();
  final _descC = TextEditingController();

  bool _isIncome = true;
  String? _category;
  DateTime? _date;
  bool _isSubmitting = false;

  bool get _isEditing => widget.transaction != null;

  @override
  void initState() {
    super.initState();
    final t = widget.transaction;
    if (t != null) {
      _isIncome = t.isIncome;
      _category = t.category;
      _date = t.date;
      _amountC.text = formatNumber(t.amount);
      _dateC.text = formatDateSlash(t.date);
      _descC.text = t.description;
    }
  }

  @override
  void dispose() {
    _amountC.dispose();
    _dateC.dispose();
    _descC.dispose();
    super.dispose();
  }

  InputDecoration _decoration(
    String hint, {
    Widget? suffixIcon,
    String? prefixText,
  }) {
    OutlineInputBorder border(Color color, [double width = 1]) =>
        OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: color, width: width),
        );

    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(fontSize: 12, color: Colors.grey.shade500),
      prefixText: prefixText,
      suffixIcon: suffixIcon,
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
      errorStyle: const TextStyle(fontSize: 11),
      border: border(Colors.grey.shade400),
      enabledBorder: border(Colors.grey.shade400),
      focusedBorder: border(AppColors.primary, 1.5),
      errorBorder: border(Colors.red),
      focusedErrorBorder: border(Colors.red, 1.5),
    );
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _date ?? now,
      firstDate: DateTime(2020),
      lastDate: now,
    );
    if (picked != null) {
      setState(() {
        _date = picked;
        _dateC.text = formatDateSlash(picked);
      });
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate() || _isSubmitting) return;

    setState(() => _isSubmitting = true);

    final newTransaction = TransactionModel(
      id: widget.transaction?.id,
      category: _category!,
      amount: int.parse(_amountC.text.replaceAll('.', '')),
      isIncome: _isIncome,
      date: _date!,
      description: _descC.text.trim(),
    );

    try {
      if (_isEditing) {
        await AppState.instance.updateTransaction(
          widget.transaction!,
          newTransaction,
        );
      } else {
        await AppState.instance.addTransaction(newTransaction);
      }

      if (!mounted) return;
      final messenger = ScaffoldMessenger.of(context);
      Navigator.pop(context);
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            _isEditing ? 'Transaction updated' : 'Transaction saved',
          ),
        ),
      );
    } on ApiException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message)),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to save transaction')),
      );
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  Future<void> _delete() async {
    if (_isSubmitting) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete transaction?'),
        content: const Text('This transaction will be removed permanently.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    setState(() => _isSubmitting = true);
    try {
      await AppState.instance.deleteTransaction(widget.transaction!);

      if (!mounted) return;
      final messenger = ScaffoldMessenger.of(context);
      Navigator.pop(context);
      messenger.showSnackBar(
        const SnackBar(content: Text('Transaction deleted')),
      );
    } on ApiException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message)),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to delete transaction')),
      );
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final categories = _isIncome ? incomeCategories : expenseCategories;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _isEditing ? 'Edit Transaction' : 'Add Transaction',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TypeToggle(
                value: _isIncome,
                allowDeselect: false,
                onChanged: (v) {
                  if (v == null || v == _isIncome) return;
                  setState(() {
                    _isIncome = v;
                    _category = null;
                  });
                },
              ),
              const SizedBox(height: 16),
              _FormCard(
                label: 'Amount',
                child: TextFormField(
                  controller: _amountC,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(12),
                    RupiahInputFormatter(),
                  ],
                  style: const TextStyle(fontSize: 13),
                  decoration: _decoration('Rp 0', prefixText: 'Rp '),
                  validator: (v) {
                    final amount = int.tryParse((v ?? '').replaceAll('.', ''));
                    if (amount == null || amount <= 0) return 'Enter an amount';
                    return null;
                  },
                ),
              ),
              _FormCard(
                label: 'Category',
                child: DropdownButtonFormField<String>(
                  key: ValueKey(_isIncome),
                  value: _category,
                  isExpanded: true,
                  decoration: _decoration(''),
                  hint: Text(
                    'Select Category',
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
                  ),
                  style: const TextStyle(fontSize: 13, color: Colors.black87),
                  items: categories
                      .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                      .toList(),
                  onChanged: (v) => setState(() => _category = v),
                  validator: (v) => v == null ? 'Select a category' : null,
                ),
              ),
              _FormCard(
                label: 'Date',
                child: TextFormField(
                  controller: _dateC,
                  readOnly: true,
                  onTap: _pickDate,
                  style: const TextStyle(fontSize: 13),
                  decoration: _decoration(
                    'dd / mm / yyyy',
                    suffixIcon: const Icon(
                      Icons.calendar_today_outlined,
                      size: 18,
                    ),
                  ),
                  validator: (v) =>
                      (v == null || v.isEmpty) ? 'Select a date' : null,
                ),
              ),
              _FormCard(
                label: 'Description',
                child: TextFormField(
                  controller: _descC,
                  style: const TextStyle(fontSize: 13),
                  decoration: _decoration('Add notes...'),
                ),
              ),
              const SizedBox(height: 8),
              IgnorePointer(
                ignoring: _isSubmitting,
                child: PrimaryButton(
                  text: _isSubmitting ? 'SAVING...' : 'SAVE TRANSACTION',
                  onPressed: () {
                    _save();
                  },
                ),
              ),
              if (_isEditing) ...[
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  height: 46,
                  child: OutlinedButton(
                    onPressed: _isSubmitting ? null : _delete,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.red,
                      side: const BorderSide(color: Colors.red),
                      shape: const StadiumBorder(),
                    ),
                    child: const Text(
                      'DELETE TRANSACTION',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _FormCard extends StatelessWidget {
  final String label;
  final Widget child;

  const _FormCard({required this.label, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 3)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          child,
        ],
      ),
    );
  }
}