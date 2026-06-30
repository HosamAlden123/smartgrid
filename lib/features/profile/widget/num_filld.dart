import 'package:flutter/material.dart';

import '../../../core/style/repo.dart';

class NumField extends StatefulWidget {
  final String suffix;
  final String initial;
  final TextEditingController? controller;
  const NumField({
    super.key,
    required this.suffix,
    required this.initial,
    this.controller,
  });

  @override
  State<NumField> createState() => _NumFieldState();
}

class _NumFieldState extends State<NumField> {
  late final TextEditingController _internalController;
  late final TextEditingController _activeController;

  @override
  void initState() {
    super.initState();
    if (widget.controller != null) {
      _activeController = widget.controller!;
      // If no text set yet, seed with initial
      if (_activeController.text.isEmpty) {
        _activeController.text = widget.initial;
      }
    } else {
      _internalController = TextEditingController(text: widget.initial);
      _activeController = _internalController;
    }
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _internalController.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: StyleRepo.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: StyleRepo.border),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _activeController,
              keyboardType: TextInputType.number,
              textDirection: TextDirection.ltr,
              style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  fontFeatures: [FontFeature.tabularFigures()]),
              decoration: const InputDecoration(
                border: InputBorder.none,
                isCollapsed: true,
              ),
            ),
          ),
          Text(widget.suffix,
              style: const TextStyle(fontSize: 12, color: StyleRepo.black)),
        ],
      ),
    );
  }
}
