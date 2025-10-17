import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DontConnectFrame extends ConsumerWidget {
  const DontConnectFrame({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ThemeData theme = Theme.of(context);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20),
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 75, 75, 75).withAlpha(200),
        boxShadow: [
          BoxShadow(
            color: const Color.fromARGB(255, 47, 47, 47).withAlpha(200),
            blurRadius: 50,
            spreadRadius: 50,
          ),
        ],
      ),
      child: title(theme),
    );
  }

  Widget title(ThemeData theme) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.signal_wifi_statusbar_connected_no_internet_4,
          color: theme.focusColor,
          size: 50,
        ),
        Text(
          "Отсутствует подключение к интернету.",
          textAlign: TextAlign.center,
          style: theme.textTheme.displayLarge?.copyWith(
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
