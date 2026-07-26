import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:project_setup/core/constants/text_styles.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../constants/app_color.dart';
import '../constants/const.dart';

class CustomButton extends StatefulWidget {
  const CustomButton({
    super.key,
    required this.text,
    this.customText,
    this.height = Const.kButtonHeight,
    this.width = double.infinity,
    this.bgGradient,
    this.bgColor,
    this.splashColor,
    this.textStyle,
    this.borderRadius = 0,
    this.onTap,
    this.border,
    this.addBottomPadding = false,
    this.textPadding,
    this.iconPath,
  });

  ///  Primary button
  CustomButton.primary({
    Key? key,
    required String text,
    Widget? customText,
    double height = Const.kButtonHeight,
    double? width = double.infinity,
    VoidCallback? onTap,
    String? iconPath,
    bool addBottomPadding = false,
    EdgeInsetsGeometry? textPadding,
    double borderRadius = 12,
    TextStyle? textStyle,
    Color bgColor = AppColor.primaryBg,
    Color borderColor = AppColor.borderColor,
    double borderThickness = 1,
  }) : this(
         key: key,
         text: text,
         customText: customText,
         height: height,
         width: width,
         onTap: onTap,
         iconPath: iconPath,
         addBottomPadding: addBottomPadding,
         bgColor: bgColor,
         textPadding: textPadding,
         borderRadius: borderRadius,
         textStyle:
             textStyle ??
             TextStyles.textSmBold.copyWith(color: AppColor.whiteColor),
         border: Border.all(color: borderColor, width: borderThickness),
       );

  final String text;
  final Widget? customText;
  final double? height;
  final double? width;
  final Gradient? bgGradient;
  final Color? bgColor;
  final Color? splashColor;
  final TextStyle? textStyle;
  final double borderRadius;
  final VoidCallback? onTap;
  final BoxBorder? border;
  final bool addBottomPadding;
  final EdgeInsetsGeometry? textPadding;
  final String? iconPath;

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  @override
  Widget build(BuildContext context) {
    final bool isDisabled = widget.onTap == null;
    final Color disabledColor = AppColor.borderColor;

    final TextStyle defaultTextStyle =
        widget.textStyle ?? Theme.of(context).textTheme.labelLarge!;

    double safePadding = 0;
    if (Platform.isAndroid && widget.addBottomPadding) {
      final bottomInset = MediaQuery.of(context).padding.bottom;
      safePadding = bottomInset;
    } else if (Platform.isIOS && widget.addBottomPadding) {
      safePadding = 8;
    }

    return Container(
      margin: EdgeInsets.only(bottom: safePadding),
      decoration: BoxDecoration(
        gradient: widget.bgColor == null ? (widget.bgGradient) : null,
        color: widget.bgColor != null
            ? (isDisabled ? disabledColor : widget.bgColor)
            : null,
        border: widget.border,
        borderRadius: BorderRadius.circular(widget.borderRadius),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: widget.onTap != null
              ? () {
                  widget.onTap?.call();
                  // unfocus if needed
                }
              : null,
          splashColor: widget.splashColor,
          borderRadius: BorderRadius.circular(widget.borderRadius),
          child: SizedBox(
            height: widget.height,
            width: widget.width,
            child: Padding(
              padding: widget.textPadding ?? EdgeInsets.zero,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (widget.iconPath != null) ...[
                    Skeleton.replace(
                      replacement: const Bone.circle(size: 16),
                      child: SvgPicture.asset(widget.iconPath!),
                    ),
                    const SizedBox(width: 8),
                  ],

                  widget.customText ??
                      Text(widget.text, style: defaultTextStyle),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class CustomBottomButton extends StatelessWidget {
  final Color bgColor, dividerColor, buttonColor, borderColor;
  final String text;
  final EdgeInsetsGeometry? margin;
  final double dividerThickness, borderThickness;
  final VoidCallback? onTap;
  final bool bottomSafeArea;

  const CustomBottomButton({
    super.key,
    required this.text,
    this.margin,
    required this.onTap,
    required this.bgColor,
    required this.dividerColor,
    required this.dividerThickness,
    this.buttonColor = AppColor.primaryBg,
    this.borderColor = AppColor.borderColor,
    this.borderThickness = 1,
    this.bottomSafeArea = false,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedPadding(
      duration: const Duration(milliseconds: 100),
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        color: bgColor,
        child: SafeArea(
          top: false,
          bottom: bottomSafeArea,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Divider(
                color: dividerColor,
                height: 0,
                thickness: dividerThickness,
              ),
              Container(
                margin:
                    margin ??
                    EdgeInsetsDirectional.symmetric(
                      horizontal: 16,
                      vertical: 16,
                    ),
                child: CustomButton.primary(
                  text: text,
                  addBottomPadding: true,
                  onTap: onTap,
                  bgColor: buttonColor,
                  borderColor: borderColor,
                  borderThickness: borderThickness,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomBottomRow extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? margin;

  const CustomBottomRow({super.key, required this.child, this.margin});

  @override
  Widget build(BuildContext context) {
    return AnimatedPadding(
      duration: const Duration(milliseconds: 100),
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(margin: margin, child: child),
    );
  }
}
