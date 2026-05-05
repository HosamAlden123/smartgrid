import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AppElevatedButton extends StatefulWidget {
  final Function() onPressed;
  final Widget child;
  final ButtonStyle? style;
  final Color? loadingIndicatorColor;

  const AppElevatedButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.style,
    this.loadingIndicatorColor,
  });

  @override
  State<AppElevatedButton> createState() => _AppElevatedButtonState();
}

class _AppElevatedButtonState extends State<AppElevatedButton> {
  late bool _isLoading;

  @override
  void initState() {
    _isLoading = false;
    super.initState();
  }

  Future<void> _onPressed() async {
    if (_isLoading) return;
    setState(() {
      _isLoading = true;
    });
    await widget.onPressed();
    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: _onPressed,
      style: widget.style,
      child: _isLoading
          ? SizedBox(
        width: 20,
        height: 20,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          color: widget.loadingIndicatorColor ?? Colors.white,
        ),
      )
          : widget.child,
    );
  }
}