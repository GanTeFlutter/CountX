import 'package:akillisletme/product/const/app_paddings.dart';
import 'package:akillisletme/product/init/language/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class GroupFilterBar extends StatelessWidget {
  const GroupFilterBar({
    required this.groups,
    required this.selectedGroup,
    required this.onGroupSelected,
    super.key,
  });

  final List<String> groups;
  final String? selectedGroup;
  final ValueChanged<String?> onGroupSelected;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: 48,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: AppPaddings.l),
            children: [
              Padding(
                padding: const EdgeInsets.only(right: AppPaddings.s),
                child: FilterChip(
                  label: Text(LocaleKeys.home_allGroups.tr()),
                  selected: selectedGroup == null,
                  onSelected: (_) => onGroupSelected(null),
                ),
              ),
              ...groups.map(
                (group) => Padding(
                  padding: const EdgeInsets.only(right: AppPaddings.s),
                  child: FilterChip(
                    label: Text(group),
                    selected: selectedGroup == group,
                    onSelected: (_) => onGroupSelected(group),
                  ),
                ),
              ),
            ],
          ),
        ),
        const Divider(indent: AppPaddings.l, endIndent: AppPaddings.l),
      ],
    );
  }
}
