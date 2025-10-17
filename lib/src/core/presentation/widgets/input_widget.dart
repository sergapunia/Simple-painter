import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class InputWidget extends ConsumerStatefulWidget {
  const InputWidget({
    super.key,
    required this.controller,
    required this.hint,
    required this.lable,
    this.margin,
    this.obscure,
    this.maxLength,
  });
  final TextEditingController controller;
  final String lable;
  final String hint;
  final EdgeInsets? margin;
  final bool? obscure;
  final int? maxLength;
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _InputWidgetState();
}

class _InputWidgetState extends ConsumerState<InputWidget> {
  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    return Container(
      margin: widget.margin,
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        border: Border.all(color: theme.hoverColor),
        borderRadius: BorderRadius.circular(8),
        image: DecorationImage(
          image: AssetImage("assets/back.png"),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            Color.fromARGB(155, 19, 19, 19),
            BlendMode.color,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsetsGeometry.only(bottom: 0),
            child: Text(
              widget.lable,
              style: theme.textTheme.displayLarge?.copyWith(
                color: theme.hintColor,
                fontSize: 12,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          TextField(
            onTapOutside: (_) {
              FocusManager.instance.primaryFocus?.unfocus();
            },
            obscureText: widget.obscure ?? false,
            obscuringCharacter: "*",
            cursorColor: theme.focusColor,
            style: theme.textTheme.displayLarge,
            controller: widget.controller,
            maxLength: widget.maxLength,
            decoration: InputDecoration(
              counterText: "",
              contentPadding: EdgeInsets.zero,
              hintText: widget.hint,
              hintStyle: theme.textTheme.displayLarge?.copyWith(
                color: theme.hintColor,
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
              alignLabelWithHint: false,
              border: border(theme),
              enabledBorder: border(theme),
              errorBorder: border(theme),
              focusedBorder: border(theme),
            ),
          ),
        ],
      ),
    );
  }

  UnderlineInputBorder border(ThemeData theme) {
    return UnderlineInputBorder(
      borderSide: BorderSide(color: theme.hoverColor, style: BorderStyle.solid),
    );
  }
}
