import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/responsive.dart';
import 'custom_input_field.dart';
import 'custom_date_field.dart';
import 'add_project_button.dart';

class AddTaskForm extends StatefulWidget {
  const AddTaskForm({super.key});

  @override
  State<AddTaskForm> createState() => _AddTaskFormState();
}

class _AddTaskFormState extends State<AddTaskForm> {
  final TextEditingController _projectNameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  DateTime? _startDate;
  DateTime? _endDate;

  @override
  void initState() {
    super.initState();
    _projectNameController.text = '';
    _descriptionController.text = '';
    final now = DateTime.now();
    _startDate = DateTime(now.year, now.month, now.day);
    _endDate = DateTime(now.year, now.month, now.day);
  }

  @override
  void dispose() {
    _projectNameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.backgroundBlue.withOpacity(0.3),
            AppColors.backgroundYellow.withOpacity(0.2),
          ],
        ),
      ),
      child: SingleChildScrollView(
        padding: Responsive.getPadding(
          context,
          horizontal: Responsive.isMobile(context) ? 20 : 40,
          vertical: Responsive.isMobile(context) ? 20 : 30,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Project Name Field
            CustomInputField(
              label: AppStrings.projectNameLabel,
              controller: _projectNameController,
              isMultiline: false,
            ),
            
            SizedBox(height: Responsive.getSpacing(context, 20)),
            
            // Description Field
            CustomInputField(
              label: AppStrings.descriptionLabel,
              controller: _descriptionController,
              isMultiline: true,
            ),
            
            SizedBox(height: Responsive.getSpacing(context, 20)),
            
            // Start Date Field
            CustomDateField(
              label: AppStrings.startDateLabel,
              date: _startDate,
              onTap: () => _selectStartDate(context),
            ),
            
            SizedBox(height: Responsive.getSpacing(context, 20)),
            
            // End Date Field
            CustomDateField(
              label: AppStrings.endDateLabel,
              date: _endDate,
              onTap: () => _selectEndDate(context),
            ),
            
            SizedBox(height: Responsive.getSpacing(context, 40)),
            
            // Add Project Button
            AddProjectButton(
              projectNameController: _projectNameController,
              descriptionController: _descriptionController,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _selectStartDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _startDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null && picked != _startDate) {
      setState(() {
        _startDate = picked;
      });
    }
  }

  Future<void> _selectEndDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _endDate ?? DateTime.now(),
      firstDate: _startDate ?? DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null && picked != _endDate) {
      setState(() {
        _endDate = picked;
      });
    }
  }
}
