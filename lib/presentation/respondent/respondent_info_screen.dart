import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:uuid/uuid.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_routes.dart';
import '../../core/constants/app_strings.dart';
import '../../core/utils/validators.dart';
import '../../data/models/respondent_model.dart';
import '../providers/survey_providers.dart';
import '../providers/response_providers.dart';
import '../widgets/app_button.dart';
import '../widgets/app_text_field.dart';

class RespondentInfoScreen extends ConsumerStatefulWidget {
  const RespondentInfoScreen({super.key});

  @override
  ConsumerState<RespondentInfoScreen> createState() =>
      _RespondentInfoScreenState();
}

class _RespondentInfoScreenState extends ConsumerState<RespondentInfoScreen> {
  final _formKey = GlobalKey<FormState>();
  final _idController = TextEditingController();
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  final _occupationController = TextEditingController();
  final _locationController = TextEditingController();
  String _selectedGender = AppStrings.male;

  @override
  void dispose() {
    _idController.dispose();
    _nameController.dispose();
    _ageController.dispose();
    _occupationController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  void _proceed() {
    if (!_formKey.currentState!.validate()) return;

    final respondent = RespondentModel(
      id: _idController.text.trim().isEmpty
          ? const Uuid().v4()
          : _idController.text.trim(),
      name: _nameController.text.trim(),
      gender: _selectedGender,
      age: int.parse(_ageController.text.trim()),
      occupation: _occupationController.text.trim(),
      location: _locationController.text.trim(),
    );

    ref.read(surveyFormProvider.notifier).setRespondent(respondent);
    context.push(AppRoutes.surveyForm);
  }

  @override
  Widget build(BuildContext context) {
    final survey = ref.watch(selectedSurveyProvider);
    if (survey == null) {
      return const Scaffold(
        body: Center(child: Text('No survey selected')),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(survey.title),
        backgroundColor: AppColors.background,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.primary.withValues(alpha: 0.1),
                      AppColors.primary.withValues(alpha: 0.05),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                      color: AppColors.primary.withValues(alpha: 0.3)),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.person_add_alt_1_outlined,
                      color: AppColors.primary,
                      size: 28,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppStrings.respondentInfo,
                            style: GoogleFonts.outfit(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          Text(
                            AppStrings.respondentInfoSubtitle,
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Form Fields
              AppTextField(
                label: AppStrings.respondentId,
                hint: 'Auto-generated if left empty',
                controller: _idController,
              ),
              const SizedBox(height: 16),
              AppTextField(
                label: AppStrings.fullName,
                controller: _nameController,
                validator: (v) => Validators.required(v, fieldName: 'Name'),
              ),
              const SizedBox(height: 16),

              // Gender Dropdown
              _GenderDropdown(
                value: _selectedGender,
                onChanged: (v) => setState(() => _selectedGender = v!),
              ),
              const SizedBox(height: 16),

              AppTextField(
                label: AppStrings.age,
                controller: _ageController,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                validator: Validators.age,
              ),
              const SizedBox(height: 16),
              AppTextField(
                label: AppStrings.occupation,
                controller: _occupationController,
                validator: (v) =>
                    Validators.required(v, fieldName: 'Occupation'),
              ),
              const SizedBox(height: 16),
              AppTextField(
                label: AppStrings.location,
                controller: _locationController,
                validator: (v) =>
                    Validators.required(v, fieldName: 'Location'),
              ),
              const SizedBox(height: 32),

              AppButton(
                label: AppStrings.proceedToSurvey,
                onPressed: _proceed,
                leading: const Icon(Icons.arrow_forward, color: Colors.white, size: 18),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class _GenderDropdown extends StatelessWidget {
  final String value;
  final void Function(String?) onChanged;

  const _GenderDropdown({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: value,
      onChanged: onChanged,
      dropdownColor: AppColors.surfaceVariant,
      style: const TextStyle(color: AppColors.textPrimary, fontSize: 15),
      decoration: InputDecoration(
        labelText: AppStrings.gender,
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
      items: [AppStrings.male, AppStrings.female, AppStrings.other]
          .map((g) => DropdownMenuItem(value: g, child: Text(g)))
          .toList(),
    );
  }
}
