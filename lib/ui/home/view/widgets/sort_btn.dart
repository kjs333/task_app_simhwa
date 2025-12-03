import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:tap_debouncer/tap_debouncer.dart';

import '../../../../core/theme/app_theme.dart';

//정렬 버튼 위젯
class SortBtn extends ConsumerWidget {
  final bool btnOn;
  final String text;
  final Function(WidgetRef ref) onTap;
  const SortBtn({
    super.key,
    required this.btnOn,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return TapDebouncer(
      cooldown: const Duration(milliseconds: 300),
      onTap: () => onTap(ref),
      builder: (context, onTap) {
        return GestureDetector(
          onTap: onTap,
          child: Container(
            margin: EdgeInsets.symmetric(vertical: 8, horizontal: 20),
            decoration: BoxDecoration(
              border: Border.all(
                width: 1.2,
                color: btnOn ? vrc(context).blackVSwhite! : Colors.transparent,
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(text, textAlign: TextAlign.center),
          ),
        );
      },
    );
  }
}
