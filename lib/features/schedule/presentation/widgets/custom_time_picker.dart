import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

Future<TimeOfDay?> showCustomTimePicker({
  required BuildContext context,
  required TimeOfDay initialTime,
}) {
  return showModalBottomSheet(
    context: context,
    builder: (context) {
      return SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: 250,
              child: Center(
                child: SizedBox(
                  height: _itemExtent * 3,
                  child: Row(children: [const Spacer(flex: 2)]),
                ),
              ),
            ),
          ],
        ),
      );
    },
  );
}

const _itemExtent = 60.0;
