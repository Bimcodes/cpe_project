import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/question_model.dart';

class ShortTextWidget extends StatefulWidget {
  final QuestionModel question;
  final String? initialValue;
  final void Function(String) onChanged;

  const ShortTextWidget({
    super.key,
    required this.question,
    required this.initialValue,
    required this.onChanged,
  });

  @override
  State<ShortTextWidget> createState() => _ShortTextWidgetState();
}

class _ShortTextWidgetState extends State<ShortTextWidget> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue ?? '');
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: _controller,
      onChanged: widget.onChanged,
      style: const TextStyle(color: AppColors.textPrimary, fontSize: 15),
      decoration: InputDecoration(
        hintText: widget.question.hint ?? 'Type your answer here...',
        filled: true,
        fillColor: AppColors.surfaceVariant,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.cardBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.cardBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
      ),
    );
  }
}
