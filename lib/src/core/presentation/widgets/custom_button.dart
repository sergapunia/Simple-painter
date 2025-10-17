import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CustomButton extends ConsumerStatefulWidget {
  const CustomButton({
    super.key,
    required this.title,
    required this.onTap,
    this.color,
    this.isActive,
    this.margin,
    this.textColor,
  });
  final String title;
  final Color? color;
  final bool? isActive;
  final Function onTap;
  final EdgeInsets? margin;
  final Color? textColor;
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _CustomButtonState();
}

class _CustomButtonState extends ConsumerState<CustomButton> {
  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    return InkWell(
      onTap: () {
        widget.onTap();
      },
      borderRadius: BorderRadius.circular(8),
      child: Container(
        margin: widget.margin,
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: widget.color != null
              ? null
              : LinearGradient(
                  colors: [
                    Color.fromARGB(255, 137, 36, 231),
                    Color.fromARGB(255, 106, 70, 249),
                  ],
                ),
          color: widget.color,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(
            widget.title,
            style: theme.textTheme.displayLarge?.copyWith(
              fontSize: 17,
              color: widget.textColor ?? theme.focusColor,
            ),
          ),
        ),
      ),
    );
  }
}
