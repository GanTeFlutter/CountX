import 'package:akillisletme/feature/counter_settings/widget/group_selector.dart';
import 'package:akillisletme/feature/counter_settings/widget/step_size_selector.dart';
import 'package:akillisletme/feature/counter_settings/widget/target_input.dart';
import 'package:akillisletme/feature/home/state/home_cubit.dart';
import 'package:akillisletme/product/cache/hive_v2/model/counter_model.dart';
import 'package:akillisletme/product/const/app_paddings.dart';
import 'package:akillisletme/product/init/language/locale_keys.g.dart';
import 'package:akillisletme/product/widget/app_primary_button.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';

class CounterSettingsView extends StatefulWidget {
  const CounterSettingsView({this.counter, super.key});

  final CounterModel? counter;

  @override
  State<CounterSettingsView> createState() => _CounterSettingsViewState();
}

class _CounterSettingsViewState extends State<CounterSettingsView> {
  late final TextEditingController _nameController;
  late int _stepSize;
  String? _selectedGroup;
  int? _targetValue;
  bool get _isEditing => widget.counter != null;

  @override
  void initState() {
    super.initState();
    final c = widget.counter;
    _nameController = TextEditingController(text: c?.name ?? '');
    _stepSize = c?.stepSize ?? 1;
    _selectedGroup = c?.groupName;
    _targetValue = c?.targetValue;
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _isEditing
              ? LocaleKeys.counterSettings_editTitle.tr()
              : LocaleKeys.counterSettings_createTitle.tr(),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppPaddings.l),
        children: [
          TextField(
            controller: _nameController,
            decoration: InputDecoration(
              labelText: LocaleKeys.counterSettings_name.tr(),
              hintText: LocaleKeys.counterSettings_nameHint.tr(),
            ),
            textCapitalization: TextCapitalization.sentences,
          ),
          const SizedBox(height: AppPaddings.xl),
          Text(
            LocaleKeys.counterSettings_group.tr(),
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(height: AppPaddings.s),
          GroupSelector(
            existingGroups: context.read<HomeCubit>().state.availableGroups,
            selectedGroup: _selectedGroup,
            onChanged: (group) => setState(() => _selectedGroup = group),
          ),
          const SizedBox(height: AppPaddings.xl),
          Text(
            LocaleKeys.counterSettings_stepSize.tr(),
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(height: AppPaddings.s),
          StepSizeSelector(
            value: _stepSize,
            onChanged: (size) => setState(() => _stepSize = size),
          ),
          const SizedBox(height: AppPaddings.xl),
          Text(
            LocaleKeys.counterSettings_target.tr(),
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(height: AppPaddings.s),
          TargetInput(
            value: _targetValue,
            onChanged: (val) => setState(() => _targetValue = val),
          ),
          const SizedBox(height: AppPaddings.xxxl),
          AppPrimaryButton(
            label: LocaleKeys.counterSettings_save.tr(),
            onPressed: _save,
          ),
        ],
      ),
    );
  }

  void _save() {
    final name = _nameController.text.trim();
    if (name.isEmpty) return;

    final now = DateTime.now();

    if (_isEditing) {
      final updated = widget.counter!.copyWith(
        name: name,
        groupName: () => _selectedGroup,
        stepSize: _stepSize,
        targetValue: () => _targetValue,
        lastUpdatedAt: now,
      );
      context.read<HomeCubit>().updateCounter(updated);
    } else {
      final counter = CounterModel(
        id: const Uuid().v4(),
        name: name,
        groupName: _selectedGroup,
        stepSize: _stepSize,
        targetValue: _targetValue,
        createdAt: now,
        lastUpdatedAt: now,
        sortOrder: context.read<HomeCubit>().state.counters.length,
      );
      context.read<HomeCubit>().addCounter(counter);
    }
    Navigator.of(context).pop();
  }
}
