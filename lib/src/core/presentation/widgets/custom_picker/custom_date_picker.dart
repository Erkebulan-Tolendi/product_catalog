import 'package:flutter/material.dart';
import 'package:product_catalog/src/core/presentation/widgets/custom_picker/custom_cupertino_picker.dart';

class CustomDatePicker<T> extends StatefulWidget {
  final int itemCount;
  final Function(int)? onSelectedItemChanged;
  final Widget Function(int) itemBuilder;
  final int? initIndex;
  final double? width;
  const CustomDatePicker({
    super.key,
    required this.itemCount,
    this.onSelectedItemChanged,
    required this.itemBuilder,
    this.initIndex,
    this.width = 64,
  });

  @override
  State<CustomDatePicker> createState() => _CustomDatePickerState();
}

class _CustomDatePickerState extends State<CustomDatePicker> {
  late FixedExtentScrollController _scrollController;

  @override
  void initState() {
    _scrollController = FixedExtentScrollController(initialItem: widget.initIndex ?? 0);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        IconButton(
          splashRadius: 20,
          constraints: const BoxConstraints(minHeight: 40, minWidth: 40),
          padding: EdgeInsets.zero,
          onPressed: () {
            _scrollController.animateToItem(
              0,
              duration: const Duration(milliseconds: 500),
              curve: Curves.linear,
            );
          },
          icon: const Icon(Icons.keyboard_arrow_up_rounded),
        ),
        const SizedBox(height: 5),
        SizedBox(
          height: 343 - 114,
          width: widget.width,
          child: CupertinoPicker(
            scrollController: _scrollController,
            squeeze: 0.87,
            diameterRatio: 10,
            selectionOverlay: Container(),
            backgroundColor: Colors.transparent,
            onSelectedItemChanged: widget.onSelectedItemChanged,
            itemExtent: 34,
            children: List.generate(widget.itemCount, (index) => widget.itemBuilder(index)),
          ),
        ),
        const SizedBox(height: 5),
        IconButton(
          splashRadius: 20,
          constraints: const BoxConstraints(minHeight: 40, minWidth: 40),
          padding: EdgeInsets.zero,
          onPressed: () {
            _scrollController.animateToItem(
              widget.itemCount - 1,
              duration: const Duration(milliseconds: 500),
              curve: Curves.linear,
            );
          },
          icon: const Icon(Icons.keyboard_arrow_down_rounded),
        ),
      ],
    );
  }
}
