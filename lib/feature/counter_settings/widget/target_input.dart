import 'package:akillisletme/product/init/language/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class TargetInput extends StatefulWidget {
  const TargetInput({
    required this.value,
    required this.onChanged,
    super.key,
  });

  final int? value;
  final ValueChanged<int?> onChanged;

  @override
  State<TargetInput> createState() => _TargetInputState();
}

class _TargetInputState extends State<TargetInput> {
  late final TextEditingController _controller;
  late bool _hasTarget;

  @override
  void initState() {
    super.initState();
    _hasTarget = widget.value != null;
    _controller = TextEditingController(
      text: widget.value != null ? '${widget.value}' : '',
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(
            _hasTarget
                ? LocaleKeys.counterSettings_target.tr()
                : LocaleKeys.counterSettings_noTarget.tr(),
          ),
          value: _hasTarget,
          onChanged: (val) {
            setState(() => _hasTarget = val);
            if (!val) {
              widget.onChanged(null);
              _controller.clear();
            }
          },
        ),
        if (_hasTarget)
          TextField(
            controller: _controller,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              hintText: LocaleKeys.counterSettings_targetHint.tr(),
              isDense: true,
            ),
            onChanged: (val) {
              final parsed = int.tryParse(val);
              widget.onChanged(parsed);
            },
          ),
      ],
    );
  }
}
