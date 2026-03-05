import 'package:akillisletme/product/const/app_paddings.dart';
import 'package:akillisletme/product/init/language/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class GroupSelector extends StatefulWidget {
  const GroupSelector({
    required this.existingGroups,
    required this.selectedGroup,
    required this.onChanged,
    super.key,
  });

  final List<String> existingGroups;
  final String? selectedGroup;
  final ValueChanged<String?> onChanged;

  @override
  State<GroupSelector> createState() => _GroupSelectorState();
}

class _GroupSelectorState extends State<GroupSelector> {
  bool _isCreatingNew = false;
  final _newGroupController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Eğer seçili grup mevcut listede yoksa ve doluysa, yeni grup modunda başla
    final selected = widget.selectedGroup;
    if (selected != null && !widget.existingGroups.contains(selected)) {
      _isCreatingNew = true;
      _newGroupController.text = selected;
    }
  }

  @override
  void dispose() {
    _newGroupController.dispose();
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
            // "Grup Yok" chip'i
            ChoiceChip(
              label: Text(LocaleKeys.counterSettings_noGroup.tr()),
              selected: widget.selectedGroup == null && !_isCreatingNew,
              onSelected: (_) {
                setState(() => _isCreatingNew = false);
                widget.onChanged(null);
              },
            ),
            // Mevcut gruplar
            ...widget.existingGroups.map(
              (group) => ChoiceChip(
                label: Text(group),
                selected: widget.selectedGroup == group && !_isCreatingNew,
                onSelected: (_) {
                  setState(() => _isCreatingNew = false);
                  widget.onChanged(group);
                },
              ),
            ),
            // "Yeni Grup" chip'i
            ChoiceChip(
              avatar: _isCreatingNew ? null : const Icon(Icons.add, size: 18),
              label: Text(LocaleKeys.counterSettings_newGroup.tr()),
              selected: _isCreatingNew,
              onSelected: (_) {
                setState(() => _isCreatingNew = true);
                _newGroupController.clear();
                widget.onChanged(null);
              },
            ),
          ],
        ),
        if (_isCreatingNew) ...[
          const SizedBox(height: AppPaddings.m),
          TextField(
            controller: _newGroupController,
            autofocus: true,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(
              hintText: LocaleKeys.counterSettings_newGroupHint.tr(),
              isDense: true,
            ),
            onChanged: (text) {
              final trimmed = text.trim();
              widget.onChanged(trimmed.isEmpty ? null : trimmed);
            },
          ),
        ],
      ],
    );
  }
}
