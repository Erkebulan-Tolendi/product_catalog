import 'package:flutter/cupertino.dart';
import 'package:product_catalog/src/core/theme/resources.dart';

class AppSwitch extends StatelessWidget {
  final AppSwitchSize size;
  final bool value;
  final Function(bool) onChanged;

  const AppSwitch({
    super.key,
    this.size = AppSwitchSize.medium,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size.width,
      height: size.height,
      child: FittedBox(
        child: CupertinoSwitch(
          value: value,
          onChanged: onChanged,
          activeTrackColor: AppColors.primary500,
          inactiveTrackColor: AppColors.grayLight1,
          inactiveThumbColor: AppColors.grayDeep2,
          trackOutlineColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return AppColors.primary500;
            }
            return AppColors.grayLight1;
          }),
          trackOutlineWidth: WidgetStateProperty.all(6.0),
        ),
      ),
    );
  }
}

enum AppSwitchSize {
  xSmall(width: 40.0, height: 24.0),
  small(width: 56.0, height: 32.0),
  medium(width: 64.0, height: 40.0),
  large(width: 80.0, height: 48.0);

  const AppSwitchSize({required this.width, required this.height});

  final double width;
  final double height;
}
