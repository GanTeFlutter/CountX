import 'package:akillisletme/product/const/app_paddings.dart';
import 'package:akillisletme/product/init/language/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class StepSizeSelector extends StatefulWidget {
  const StepSizeSelector({
    required this.value,
    required this.onChanged,
    super.key,
  });

  final int value;
  final ValueChanged<int> onChanged;

  @override
  State<StepSizeSelector> createState() => _StepSizeSelectorState();
}

class _StepSizeSelectorState extends State<StepSizeSelector> {
  static const _presets = [1, 5, 10, 33];
  bool _isCustom = false;
  final _customController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _isCustom = !_presets.contains(widget.value);
    if (_isCustom) {
      _customController.text = '${widget.value}';
    }
  }

  @override
  void dispose() {
    _customController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: AppPaddings.s,
          runSpacing: AppPaddings.s,
          children: [
            ..._presets.map(
              (p) => ChoiceChip(
                label: Text('+$p'),
                selected: !_isCustom && widget.value == p,
                onSelected: (_) {
                  setState(() => _isCustom = false);
                  widget.onChanged(p);
                },
              ),
            ),
            ChoiceChip(
              label: Text(LocaleKeys.counterSettings_custom.tr()),
              selected: _isCustom,
              onSelected: (_) {
                setState(() => _isCustom = true);
              },
            ),
          ],
        ),
        if (_isCustom) ...[
          const SizedBox(height: AppPaddings.m),
          SizedBox(
            width: 120,
            child: TextField(
              controller: _customController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                prefixText: '+',
                isDense: true,
              ),
              onChanged: (text) {
                final parsed = int.tryParse(text);
                if (parsed != null && parsed > 0) {
                  widget.onChanged(parsed);
                }
              },
            ),
          ),
        ],
      ],
    );
  }
}
