import 'package:akillisletme/feature/home/state/home_cubit.dart';
import 'package:akillisletme/product/cache/hive_v2/model/counter_model.dart';
import 'package:akillisletme/product/const/app_paddings.dart';
import 'package:akillisletme/product/init/language/locale_keys.g.dart';
import 'package:akillisletme/product/widget/app_primary_button.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';

class AddCounterSheet extends StatefulWidget {
  const AddCounterSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => BlocProvider.value(
        value: context.read<HomeCubit>(),
        child: const AddCounterSheet(),
      ),
    );
  }

  @override
  State<AddCounterSheet> createState() => _AddCounterSheetState();
}

class _AddCounterSheetState extends State<AddCounterSheet> {
  final _nameController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: AppPaddings.l,
        right: AppPaddings.l,
        top: AppPaddings.l,
        bottom: MediaQuery.viewInsetsOf(context).bottom + AppPaddings.l,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            LocaleKeys.counterSettings_createTitle.tr(),
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: AppPaddings.l),
          TextField(
            controller: _nameController,
            autofocus: true,
            decoration: InputDecoration(
              labelText: LocaleKeys.counterSettings_name.tr(),
              hintText: LocaleKeys.counterSettings_nameHint.tr(),
            ),
            textCapitalization: TextCapitalization.sentences,
          ),
          const SizedBox(height: AppPaddings.xl),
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
    final counter = CounterModel(
      id: const Uuid().v4(),
      name: name,
      createdAt: now,
      lastUpdatedAt: now,
      sortOrder: context.read<HomeCubit>().state.counters.length,
    );

    context.read<HomeCubit>().addCounter(counter);
    Navigator.of(context).pop();
  }
}
