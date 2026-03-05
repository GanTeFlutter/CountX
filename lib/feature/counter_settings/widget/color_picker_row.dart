import 'package:akillisletme/product/const/app_paddings.dart';
import 'package:akillisletme/product/const/counter_colors.dart';
import 'package:flutter/material.dart';

class ColorPickerRow extends StatelessWidget {
  const ColorPickerRow({
    required this.selectedIndex,
    required this.onChanged,
    super.key,
  });

  final int selectedIndex;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppPaddings.s,
      runSpacing: AppPaddings.s,
      children: List.generate(
        CounterColors.palette.length,
        (index) => GestureDetector(
          onTap: () => onChanged(index),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: CounterColors.palette[index],
              shape: BoxShape.circle,
              border: selectedIndex == index
                  ? Border.all(
                      color: Theme.of(context).colorScheme.onSurface,
                      width: 2.5,
                    )
                  : null,
            ),
            child: selectedIndex == index
                ? const Icon(Icons.check, size: 18, color: Colors.white)
                : null,
          ),
        ),
      ),
    );
  }
}
