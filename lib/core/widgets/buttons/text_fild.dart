
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show TextInputFormatter;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../style/repo.dart';


class PrimaryTextField extends StatefulWidget {
  final bool hasBorder;
  final String? labelText;
  final String? labelBorder;
  final String? hintText;
  final String? initialValue;
  final bool isObscureText;
  final bool isTextArea;
  final bool isEnabled;
  final bool isRequired;
  final bool autofocus;
  final bool readOnly;
  final Color fillColor;
  final Color? labelColor;
  final Color? borderColor;
  final Color? focusColor;
  final Color? textInputColor;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final Widget? prefix;
  final Widget? labelIcon;
  final TextInputType inputType;
  final TextEditingController? controller;
  final TextInputAction textInputAction;
  final FormFieldValidator? validator;
  final EdgeInsetsGeometry? padding;
  final AutovalidateMode? autovalidateMode;
  final void Function()? onTap;
  final void Function(String)? onFieldSubmitted;
  final void Function(String)? onChanged;
  final int? maxLines;
  final int? minLines;
  final TextStyle? hintStyle;
  final TextStyle? labelStyle; // <-- للتحكم في ستايل العنوان
  final TextStyle? inputStyle;
  final List<TextInputFormatter>? inputFormatters;
  final EdgeInsets? contentPadding;
  final EdgeInsetsGeometry? margin;
  final double? height;

  const PrimaryTextField({
    super.key,
    this.labelText,
    this.initialValue,
    this.isObscureText = false,
    this.isTextArea = false,
    this.readOnly = false,
    this.isEnabled = true,
    this.isRequired = true,
    this.inputType = TextInputType.text,
    this.controller,
    this.onTap,
    this.onChanged,
    this.borderColor,
    this.validator,
    this.suffixIcon,
    this.prefixIcon,
    this.prefix,
    this.labelColor,
    this.labelIcon,
    this.textInputAction = TextInputAction.next,
    this.fillColor = StyleRepo.white,
    this.autofocus = false,
    this.hintText,
    this.padding,
    this.onFieldSubmitted,
    this.maxLines,
    this.minLines,
    this.hintStyle,
    this.labelStyle,
    this.inputStyle,
    this.labelBorder,
    this.focusColor,
    this.textInputColor,
    this.inputFormatters,
    this.hasBorder = true,
    this.autovalidateMode = AutovalidateMode.onUserInteraction,
    this.contentPadding,
    this.margin,
    this.height,
  });

  @override
  State<PrimaryTextField> createState() => _PrimaryTextFieldState();
}

class _PrimaryTextFieldState extends State<PrimaryTextField> {
  bool isVisibleText = false;
  TextDirection? _textDirection;

  // Determine text direction based on the first character
  TextDirection _getTextDirection(String text) {
    if (text.isEmpty) return TextDirection.ltr;

    // Check if the first character is RTL
    final firstChar = text.characters.first;
    final isRTL = RegExp(
      r'[\u0600-\u06FF\u0750-\u077F\u08A0-\u08FF\uFB50-\uFDFF\uFE70-\uFEFF]',
    ).hasMatch(firstChar);

    return isRTL ? TextDirection.rtl : TextDirection.ltr;
  }

  // Update text direction when text changes
  void _updateTextDirection(String text) {
    final newDirection = _getTextDirection(text);
    if (newDirection != _textDirection) {
      update(() {
        _textDirection = newDirection;
        widget.controller?.selection = TextSelection.fromPosition(
          TextPosition(offset: widget.controller!.text.length),
        );
      });
    }
  }

  @override
  void initState() {
    super.initState();
    // Initialize text direction based on initial value if available
    if (widget.initialValue != null && widget.initialValue!.isNotEmpty) {
      _textDirection = _getTextDirection(widget.initialValue!);
      widget.controller?.text = widget.initialValue!;
    }

    // Set up focus listener to position cursor at the end when focus is gained
    if (widget.controller != null) {
      if (widget.controller!.text.isNotEmpty) {
        _textDirection = _getTextDirection(widget.controller!.text);
      }
      // Position cursor at the end of text when focus is gained
      widget.controller!.selection = TextSelection.fromPosition(
        TextPosition(offset: widget.controller!.text.length),
      );
    }
  }

  AutovalidateMode autoValidateMode = AutovalidateMode.disabled;

  @override
  Widget build(BuildContext context) {
    bool isTablet(BuildContext context) {
      final width = MediaQuery.of(context).size.width;
      return width > 600;
    }

    return Padding(
      padding: widget.padding ?? EdgeInsets.symmetric(horizontal: 20.w),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.labelText != null) ...[
            Row(
              children: [
                if (widget.labelIcon != null) ...[
                  widget.labelIcon!,
                  SizedBox(width: 8.w),
                ],
                Text(
                  widget.labelText!,
                  style:
                  widget.labelStyle ??
                      Theme.of(context).textTheme.bodyMedium!.copyWith(
                        color: widget.labelColor ?? StyleRepo.black,
                        fontSize: 14.sp,
                      ),
                ),
                // if (widget.isRequired)
                //   Text(
                //     ' *',
                //     style: Theme.of(
                //       context,
                //     ).textTheme.bodySmall?.copyWith(color: AppColors.red),
                //   ),
              ],
            ),
            SizedBox(height: 5.h),
          ],
          TextFormField(
            maxLength: widget.maxLines,
            cursorColor: StyleRepo.grey,
            validator: widget.validator,
            autovalidateMode: autoValidateMode,
            controller: widget.controller,
            onTap: widget.onTap,
            inputFormatters: widget.inputFormatters,
            textInputAction: widget.textInputAction,


            textAlign: TextAlign.right,
            autofocus: widget.autofocus,
            textAlignVertical: TextAlignVertical.center,

            onChanged: (value) {
              if (value == "") {
                setState(() {
                  autoValidateMode = AutovalidateMode.disabled;
                });
              } else {
                setState(() {
                  autoValidateMode = AutovalidateMode.always;
                });
              }

              if (widget.onChanged != null) {
                widget.onChanged!(value);
              }
              if (value.isNotEmpty) {
                _updateTextDirection(value);
              } else {
                // _textDirection = context.locale.languageCode == 'en' ? TextDirection.ltr : TextDirection.rtl;
                }
            },
            initialValue: widget.initialValue,
            style:
            widget.inputStyle ??
                Theme.of(context).textTheme.labelMedium!.copyWith(
                  color: widget.textInputColor ?? StyleRepo.black,
                  fontWeight: FontWeight.w400,
                  fontFamily: widget.inputType == TextInputType.phone ? 'Poppins' : null,
                ),
            onTapOutside: (event) {
              FocusManager.instance.primaryFocus?.unfocus();
            },
            onFieldSubmitted: widget.onFieldSubmitted,
            decoration: InputDecoration(
              isDense: true,

              // مهم لتقليل المساحة والمساعدة في المحاذاة العمودية
              labelText: widget.labelBorder,
              labelStyle: const TextStyle(color: StyleRepo.primary),
              floatingLabelBehavior: FloatingLabelBehavior.always,
              hintText: widget.hintText,
              hintStyle:
              widget.hintStyle ??
                  Theme.of(
                    context,
                  ).textTheme.bodySmall!.copyWith(color: StyleRepo.grey),
              // hintTextDirection: widget.inputType == TextInputType.phone ? TextDirection.rtl : null,
              filled: true,
              fillColor: widget.fillColor,
              errorMaxLines: 3,
              prefixIconConstraints: BoxConstraints(
                minWidth: 40.w,
                minHeight: 40.h,
              ),

              prefixIcon: (widget.prefixIcon != null || widget.prefix != null)
                  ? Padding(
                padding: EdgeInsetsDirectional.only(
                  start: 10.w,
                  end: 5.w,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (widget.prefixIcon != null)
                      IconTheme(
                        data: Theme.of(context).iconTheme.copyWith(
                          size: 20.sp,
                          color: StyleRepo.grey,
                        ),
                        child: widget.prefixIcon!,
                      ),
                    if (widget.prefixIcon != null && widget.prefix != null) SizedBox(width: 5.w),
                    if (widget.prefix != null) widget.prefix!,
                  ],
                ),
              )
                  : null,
              suffixIcon:
              widget.suffixIcon ??
                  (widget.isObscureText
                      ? IconButton(
                    onPressed: () {
                      update(() {
                        isVisibleText = !isVisibleText;
                      });
                    },
                    icon: isVisibleText
                        ? Icon(
                      Icons.visibility,
                      color: StyleRepo.grey,
                    )
                        :  Icon(
                      Icons.visibility_off,
                      color: StyleRepo.grey,
                    ),
                  )
                      : null),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(widget.hasBorder ? 60.r : 10.r),
                borderSide: widget.hasBorder
                    ? BorderSide(
                  width: 1.5,
                  color: widget.borderColor ?? StyleRepo.primary,
                )
                    : BorderSide.none,
              ),

              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(widget.hasBorder ? 60.r : 10.r),
                borderSide: widget.hasBorder
                    ? BorderSide(
                  width: 1.5,
                  color: widget.focusColor ?? StyleRepo.primary,
                )
                    : BorderSide.none,
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.r),
                borderSide: const BorderSide(width: 1, color: StyleRepo.error),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.r),
                borderSide: const BorderSide(width: 1, color: StyleRepo.error),
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: isTablet(context) ? 35.w : 10.w,
                vertical: isTablet(context) ? 40.h : 20.h,
              ),
            ),
            keyboardType: widget.inputType,
            obscureText: widget.isObscureText && !isVisibleText,
            maxLines: widget.maxLines ?? (widget.isTextArea ? 4 : 1),
            minLines: widget.minLines ?? (widget.isTextArea ? 4 : 1),
            readOnly: widget.readOnly || widget.onTap != null,
            enabled: widget.isEnabled,
          ),
        ],
      ),
    );
  }

  update(VoidCallback fn) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        setState(() {
          fn();
        });
      }
    });
  }
}
