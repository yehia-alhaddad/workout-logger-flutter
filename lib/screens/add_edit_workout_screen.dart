/// Add/Edit Workout Screen
///
/// Professional workout creation/editing with animated form fields,
/// type selection, difficulty slider, and comprehensive validation

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';

import '../models/workout.dart';
import '../providers/workout_provider.dart';
import '../utils/helpers.dart';

class AddEditWorkoutScreen extends StatefulWidget {
  final Workout? existingWorkout;

  const AddEditWorkoutScreen({
    super.key,
    this.existingWorkout,
  });

  @override
  State<AddEditWorkoutScreen> createState() => _AddEditWorkoutScreenState();
}

class _AddEditWorkoutScreenState extends State<AddEditWorkoutScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _imagePicker = ImagePicker();

  late TextEditingController _titleController;
  late TextEditingController _durationController;
  late TextEditingController _caloriesController;
  late TextEditingController _notesController;

  String _selectedType = 'Cardio';
  late DateTime _selectedDate;
  TimeOfDay? _selectedTime;
  bool _isLoading = false;
  int _intensityLevel = 3;
  String? _selectedImagePath;

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  final List<Map<String, dynamic>> _workoutTypes = [
    {
      'name': 'Cardio',
      'icon': Icons.directions_run_rounded,
      'color': const Color(0xFFE74C3C)
    },
    {
      'name': 'Strength',
      'icon': Icons.fitness_center_rounded,
      'color': const Color(0xFF3498DB)
    },
    {
      'name': 'Flexibility',
      'icon': Icons.self_improvement_rounded,
      'color': const Color(0xFF9B59B6)
    },
    {
      'name': 'Sports',
      'icon': Icons.sports_soccer_rounded,
      'color': const Color(0xFF27AE60)
    },
    {
      'name': 'Other',
      'icon': Icons.more_horiz_rounded,
      'color': const Color(0xFFF39C12)
    },
  ];

  bool get _isEditMode => widget.existingWorkout != null;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
    );
    _animationController.forward();

    final existing = widget.existingWorkout;

    _titleController = TextEditingController(text: existing?.title ?? '');
    _durationController = TextEditingController(
      text: existing != null ? existing.durationMinutes.toString() : '',
    );
    _caloriesController = TextEditingController(
      text: existing?.calories?.toString() ?? '',
    );
    _notesController = TextEditingController(text: existing?.notes ?? '');

    _selectedType = existing?.type ?? 'Cardio';
    _selectedDate = existing?.date ?? DateTime.now();
    _selectedTime = existing != null
        ? TimeOfDay(hour: existing.date.hour, minute: existing.date.minute)
        : TimeOfDay.now();
    _selectedImagePath = existing?.imagePath;
  }

  @override
  void dispose() {
    _animationController.dispose();
    _titleController.dispose();
    _durationController.dispose();
    _caloriesController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? picked = await _imagePicker.pickImage(
        source: source,
        maxWidth: 1200,
        maxHeight: 1200,
        imageQuality: 85,
      );

      if (picked != null) {
        // Save to app directory for persistence
        final appDir = await getApplicationDocumentsDirectory();
        final fileName = 'workout_${DateTime.now().millisecondsSinceEpoch}.jpg';
        final savedPath = '${appDir.path}/$fileName';

        await File(picked.path).copy(savedPath);

        setState(() => _selectedImagePath = savedPath);
        HapticFeedback.lightImpact();
      }
    } catch (e) {
      if (mounted) {
        SnackBarHelper.showError(context, 'Failed to pick image');
      }
    }
  }

  void _showImageOptions() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.outlineVariant,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.camera_alt_rounded),
                title: const Text('Take Photo'),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.camera);
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library_rounded),
                title: const Text('Choose from Gallery'),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.gallery);
                },
              ),
              if (_selectedImagePath != null)
                ListTile(
                  leading: Icon(
                    Icons.delete_rounded,
                    color: Theme.of(context).colorScheme.error,
                  ),
                  title: Text(
                    'Remove Photo',
                    style:
                        TextStyle(color: Theme.of(context).colorScheme.error),
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    setState(() => _selectedImagePath = null);
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _pickDate() async {
    HapticFeedback.selectionClick();
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(DateTime.now().year - 2),
      lastDate: DateTime.now().add(const Duration(days: 1)),
    );

    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  Future<void> _pickTime() async {
    HapticFeedback.selectionClick();
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime ?? TimeOfDay.now(),
    );

    if (picked != null) {
      setState(() => _selectedTime = picked);
    }
  }

  Future<void> _saveWorkout() async {
    if (!_formKey.currentState!.validate()) {
      HapticFeedback.heavyImpact();
      return;
    }

    setState(() => _isLoading = true);
    HapticFeedback.mediumImpact();

    try {
      final dateTime = DateTime(
        _selectedDate.year,
        _selectedDate.month,
        _selectedDate.day,
        _selectedTime?.hour ?? 0,
        _selectedTime?.minute ?? 0,
      );

      final workout = Workout(
        id: widget.existingWorkout?.id,
        title: _titleController.text.trim(),
        type: _selectedType,
        durationMinutes: int.parse(_durationController.text.trim()),
        date: dateTime,
        calories: _caloriesController.text.trim().isEmpty
            ? null
            : int.tryParse(_caloriesController.text.trim()),
        notes: _notesController.text.trim().isEmpty
            ? null
            : _notesController.text.trim(),
        imagePath: _selectedImagePath,
      );

      final workoutProvider = context.read<WorkoutProvider>();

      if (_isEditMode) {
        await workoutProvider.updateWorkout(workout);
      } else {
        await workoutProvider.addWorkout(workout);
      }

      if (!mounted) return;

      SnackBarHelper.showSuccess(
        context,
        _isEditMode ? 'Workout updated!' : 'Workout added!',
      );
      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      SnackBarHelper.showError(context, 'Error: ${e.toString()}');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditMode ? 'Edit Workout' : 'New Workout'),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.close_rounded),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          if (_isEditMode)
            IconButton(
              icon: Icon(Icons.delete_outline, color: colorScheme.error),
              onPressed: () => _confirmDelete(),
            ),
        ],
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              // Workout Type Selection
              _buildSectionTitle('WORKOUT TYPE'),
              const SizedBox(height: 12),
              _buildTypeSelector(colorScheme),
              const SizedBox(height: 28),

              // Title Field
              _buildAnimatedField(
                delay: 100,
                child: TextFormField(
                  controller: _titleController,
                  decoration: InputDecoration(
                    labelText: 'Workout Title',
                    hintText: 'e.g., Morning Run, Upper Body',
                    prefixIcon: const Icon(Icons.edit_rounded),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  textCapitalization: TextCapitalization.words,
                  enabled: !_isLoading,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter a workout title';
                    }
                    return null;
                  },
                ),
              ),
              const SizedBox(height: 20),

              // Duration and Calories Row
              _buildAnimatedField(
                delay: 200,
                child: Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _durationController,
                        decoration: InputDecoration(
                          labelText: 'Duration',
                          hintText: '30',
                          suffixText: 'min',
                          prefixIcon: const Icon(Icons.timer_outlined),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly
                        ],
                        enabled: !_isLoading,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Required';
                          }
                          final duration = int.tryParse(value.trim());
                          if (duration == null || duration <= 0) {
                            return 'Invalid';
                          }
                          if (duration > 1440) {
                            return 'Max 24h';
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: TextFormField(
                        controller: _caloriesController,
                        decoration: InputDecoration(
                          labelText: 'Calories',
                          hintText: '200',
                          suffixText: 'kcal',
                          prefixIcon:
                              const Icon(Icons.local_fire_department_outlined),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly
                        ],
                        enabled: !_isLoading,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Date and Time Row
              _buildAnimatedField(
                delay: 300,
                child: Row(
                  children: [
                    Expanded(
                      child: _DateTimeButton(
                        icon: Icons.calendar_today_rounded,
                        label: 'Date',
                        value: DateHelper.formatDate(_selectedDate),
                        onTap: _isLoading ? null : _pickDate,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _DateTimeButton(
                        icon: Icons.access_time_rounded,
                        label: 'Time',
                        value: _selectedTime?.format(context) ?? 'Not set',
                        onTap: _isLoading ? null : _pickTime,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),

              // Intensity Level
              _buildAnimatedField(
                delay: 400,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSectionTitle('INTENSITY'),
                    const SizedBox(height: 16),
                    _buildIntensitySelector(colorScheme),
                  ],
                ),
              ),
              const SizedBox(height: 28),

              // Notes Field
              _buildAnimatedField(
                delay: 500,
                child: TextFormField(
                  controller: _notesController,
                  decoration: InputDecoration(
                    labelText: 'Notes (Optional)',
                    hintText: 'How did it feel? Any observations...',
                    alignLabelWithHint: true,
                    prefixIcon: const Padding(
                      padding: EdgeInsets.only(bottom: 64),
                      child: Icon(Icons.notes_rounded),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  maxLines: 4,
                  textCapitalization: TextCapitalization.sentences,
                  enabled: !_isLoading,
                ),
              ),
              const SizedBox(height: 28),

              // Photo Section
              _buildAnimatedField(
                delay: 550,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSectionTitle('PHOTO (OPTIONAL)'),
                    const SizedBox(height: 12),
                    GestureDetector(
                      onTap: _isLoading ? null : _showImageOptions,
                      child: Container(
                        height: _selectedImagePath != null ? 200 : 120,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: colorScheme.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: colorScheme.outlineVariant,
                            width: 1,
                          ),
                        ),
                        child: _selectedImagePath != null
                            ? ClipRRect(
                                borderRadius: BorderRadius.circular(15),
                                child: Stack(
                                  fit: StackFit.expand,
                                  children: [
                                    Image.file(
                                      File(_selectedImagePath!),
                                      fit: BoxFit.cover,
                                    ),
                                    Positioned(
                                      top: 8,
                                      right: 8,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: Colors.black54,
                                          borderRadius:
                                              BorderRadius.circular(20),
                                        ),
                                        child: IconButton(
                                          icon: const Icon(
                                            Icons.edit_rounded,
                                            color: Colors.white,
                                            size: 20,
                                          ),
                                          onPressed: _showImageOptions,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            : Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.add_a_photo_rounded,
                                    size: 40,
                                    color: colorScheme.onSurfaceVariant,
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    'Add a photo of your workout',
                                    style: TextStyle(
                                      color: colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // Save Button
              _buildAnimatedField(
                delay: 600,
                child: SizedBox(
                  height: 56,
                  child: FilledButton(
                    onPressed: _isLoading ? null : _saveWorkout,
                    style: FilledButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: _isLoading
                        ? SizedBox(
                            height: 24,
                            width: 24,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: colorScheme.onPrimary,
                            ),
                          )
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(_isEditMode
                                  ? Icons.save_rounded
                                  : Icons.add_rounded),
                              const SizedBox(width: 8),
                              Text(
                                _isEditMode ? 'Save Changes' : 'Add Workout',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: Theme.of(context).textTheme.labelMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.primary,
            letterSpacing: 1.2,
          ),
    );
  }

  Widget _buildTypeSelector(ColorScheme colorScheme) {
    return SizedBox(
      height: 90,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _workoutTypes.length,
        itemBuilder: (context, index) {
          final type = _workoutTypes[index];
          final isSelected = type['name'] == _selectedType;

          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTap: _isLoading
                  ? null
                  : () {
                      HapticFeedback.selectionClick();
                      setState(() => _selectedType = type['name']);
                    },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 80,
                decoration: BoxDecoration(
                  color: isSelected
                      ? (type['color'] as Color).withAlpha(30)
                      : colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isSelected
                        ? type['color'] as Color
                        : Colors.transparent,
                    width: 2,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      type['icon'] as IconData,
                      size: 28,
                      color: isSelected
                          ? type['color'] as Color
                          : colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      type['name'] as String,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight:
                            isSelected ? FontWeight.bold : FontWeight.normal,
                        color: isSelected
                            ? type['color'] as Color
                            : colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildIntensitySelector(ColorScheme colorScheme) {
    final intensityLabels = ['Light', 'Easy', 'Moderate', 'Hard', 'Extreme'];
    final intensityColors = [
      const Color(0xFF27AE60),
      const Color(0xFF2ECC71),
      const Color(0xFFF39C12),
      const Color(0xFFE67E22),
      const Color(0xFFE74C3C),
    ];

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(5, (index) {
            final isSelected = index + 1 == _intensityLevel;
            final color = intensityColors[index];

            return GestureDetector(
              onTap: _isLoading
                  ? null
                  : () {
                      HapticFeedback.selectionClick();
                      setState(() => _intensityLevel = index + 1);
                    },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: isSelected ? color.withAlpha(30) : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isSelected ? color : colorScheme.outlineVariant,
                    width: isSelected ? 2 : 1,
                  ),
                ),
                child: Center(
                  child: Text(
                    '${index + 1}',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight:
                          isSelected ? FontWeight.bold : FontWeight.normal,
                      color: isSelected ? color : colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 8),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          child: Text(
            intensityLabels[_intensityLevel - 1],
            key: ValueKey(_intensityLevel),
            style: TextStyle(
              color: intensityColors[_intensityLevel - 1],
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAnimatedField({required int delay, required Widget child}) {
    return TweenAnimationBuilder<double>(
      duration: Duration(milliseconds: 400 + delay),
      tween: Tween(begin: 0.0, end: 1.0),
      builder: (context, value, _) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 20 * (1 - value)),
            child: child,
          ),
        );
      },
    );
  }

  void _confirmDelete() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Workout'),
        content: const Text(
          'Are you sure you want to delete this workout? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () async {
              Navigator.pop(context);
              if (widget.existingWorkout?.id != null) {
                await context
                    .read<WorkoutProvider>()
                    .deleteWorkout(widget.existingWorkout!.id!);
                if (mounted) {
                  Navigator.pop(context);
                  SnackBarHelper.showSuccess(context, 'Workout deleted');
                }
              }
            },
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}

class _DateTimeButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final VoidCallback? onTap;

  const _DateTimeButton({
    required this.icon,
    required this.label,
    required this.value,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(color: colorScheme.outline),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(icon, color: colorScheme.primary, size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 11,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
