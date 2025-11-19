import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ThemeScope extends StatefulWidget {
  const ThemeScope({required this.child, super.key});
  final Widget child;

  @override
  State<ThemeScope> createState() => _ThemeScopeState();
}

class _ThemeScopeState extends State<ThemeScope> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies() {
    // Получаем текущую тему
    final brightness = Theme.of(context).brightness;

    // Настраиваем цвета для панели навигации
    final systemNavigationBarColor = brightness == Brightness.dark ? Colors.black : Colors.white;

    final systemNavigationBarIconBrightness =
        brightness == Brightness.dark ? Brightness.light : Brightness.dark;

    // Устанавливаем цвета панели навигации
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        systemNavigationBarColor: systemNavigationBarColor,
        systemNavigationBarIconBrightness: systemNavigationBarIconBrightness,
        statusBarColor: Colors.transparent, // Прозрачный статус-бар
        statusBarIconBrightness: systemNavigationBarIconBrightness,
      ),
    );

    super.didChangeDependencies();
  }

  @override
  void dispose() {
    // ignore: avoid-ignoring-return-values
    WidgetsBinding.instance.removeObserver(this);

    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
