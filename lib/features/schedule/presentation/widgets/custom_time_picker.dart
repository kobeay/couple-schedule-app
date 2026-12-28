import 'package:couple_schedule_app/app/theme/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

Future<TimeOfDay?> showCustomTimePicker({
  required BuildContext context,
  required TimeOfDay initialTime,
}) {
  int selectedPeriod = initialTime.hour < 12 ? 0 : 1;
  int selectedHour = initialTime.hourOfPeriod;
  int selectedMinute = initialTime.minute;

  return showModalBottomSheet<TimeOfDay>(
    context: context,
    builder: (context) {
      return SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 32, bottom: 8),
              child: SizedBox(
                height: _itemExtent * 3,
                child: Row(
                  children: [
                    const Spacer(flex: 2),
                    Expanded(
                      flex: 10,
                      child: _buildTimeWheel(
                        initialItem: selectedPeriod,
                        labels: const ['오전', '오후'],
                        fontSize: 22,
                        onSelectedItemChanged: (index) {
                          selectedPeriod = index;
                        },
                      ),
                    ),
                    Expanded(
                      flex: 10,
                      child: _buildTimeWheel(
                        initialItem: selectedHour - 1,
                        labels: List.generate(12, (index) => '${index + 1}'),
                        looping: true,
                        onSelectedItemChanged: (index) {
                          selectedHour = index + 1;
                        },
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Center(
                        child: Text(
                          ':',
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 28,
                            fontWeight: FontWeight.w500,
                            height: 1,
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 10,
                      child: _buildTimeWheel(
                        initialItem: selectedMinute,
                        labels: List.generate(
                          60,
                          (index) => index.toString().padLeft(2, '0'),
                        ),
                        looping: true,
                        onSelectedItemChanged: (index) {
                          selectedMinute = index;
                        },
                      ),
                    ),
                    const Spacer(flex: 2),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 24),
              child: TextButton(
                style: TextButton.styleFrom(
                  minimumSize: const Size(120, 52),
                  textStyle: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                onPressed: () {
                  final hour = (selectedHour % 12) + (selectedPeriod * 12);

                  Navigator.pop(
                    context,
                    TimeOfDay(hour: hour, minute: selectedMinute),
                  );
                },
                child: const Text('확인'),
              ),
            ),
          ],
        ),
      );
    },
  );
}

const _itemExtent = 60.0;

Widget _buildTimeWheel({
  required int initialItem,
  required List<String> labels,
  required ValueChanged<int> onSelectedItemChanged,
  double fontSize = 28,
  bool looping = false,
}) {
  final controller = FixedExtentScrollController(initialItem: initialItem);
  var selectedIndex = initialItem;

  return StatefulBuilder(
    builder: (context, setState) {
      return CupertinoPicker(
        scrollController: controller,
        itemExtent: _itemExtent,
        diameterRatio: 100,
        squeeze: 1,
        selectionOverlay: null,
        looping: looping,
        onSelectedItemChanged: (index) {
          setState(() => selectedIndex = index);
          onSelectedItemChanged(index);
        },
        children: List.generate(labels.length, (index) {
          final isSelected = index == selectedIndex;

          return Center(
            child: Text(
              labels[index],
              style: TextStyle(
                color: isSelected
                    ? AppColors.textPrimary
                    : AppColors.textSecondary,
                fontSize: fontSize,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
                height: 1,
              ),
            ),
          );
        }),
      );
    },
  );
}
