import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

@RoutePage()
class TempPage extends StatefulWidget {
  const TempPage({super.key, required this.child, this.hasScaffold = true});
  final bool hasScaffold;
  final Widget child;

  @override
  // ignore: library_private_types_in_public_api
  _TempPageState createState() => _TempPageState();
}

class _TempPageState extends State<TempPage> {
  @override
  Widget build(BuildContext context) {
    if (widget.hasScaffold) {
      return Scaffold(body: widget.child);
    }

    return widget.child;
  }
}
