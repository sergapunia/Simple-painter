import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:painter_test_project/src/modules/internet_connected/presentation/pages/dont_connect_frame.dart';
import 'package:painter_test_project/src/core/presentation/widgets/custom_app_bar.dart';
import 'package:painter_test_project/src/modules/internet_connected/riverpod/is_connect_internet_state.dart';

class ScaffoldWithBack extends ConsumerStatefulWidget {
  const ScaffoldWithBack({super.key, required this.body, this.appBar});
  final Widget body;
  final Widget? appBar;
  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ScaffoldWithBackState();
}

class _ScaffoldWithBackState extends ConsumerState<ScaffoldWithBack> {
  @override
  Widget build(BuildContext context) {
    bool connect = ref.watch(connectivityStateProvider);
    return Scaffold(
      body: SizedBox.expand(
        child: Stack(
          children: [
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("assets/splash/splash.png"),
                  fit: BoxFit.fill,
                ),
              ),
              child: Column(
                children: [
                  if (widget.appBar != null) CustomAppBar(body: widget.appBar!),
                  Expanded(child: SafeArea(top: false, child: widget.body)),
                ],
              ),
            ),
            if (!connect) DontConnectFrame(),
          ],
        ),
      ),
    );
  }
}
