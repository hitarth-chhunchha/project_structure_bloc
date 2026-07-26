import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_multi_formatter/formatters/phone_input_formatter.dart';
import 'package:project_setup/core/constants/text_styles.dart';

import '../../constants/app_color.dart';
import '../../constants/const.dart';

enum AppTextFieldLayout { normal, mobile, grouped }

enum AppTextFieldType { normal, required, optional }

class AppTextField extends StatefulWidget {
  final AppTextFieldLayout layout;
  final AppTextFieldType textFieldType;
  final Function()? onTap;
  final List<TextInputFormatter>? inputFormatters;
  final TextCapitalization textCapitalization;
  final double? containerHeight;
  final EdgeInsets? padding;
  final Widget? suffixIcon;
  final String? title;
  final Widget? titleSuffixWidget;
  final String? initialValue;
  final TextEditingController? textController;
  final Color? hintTextColor;
  final Color? fillColor;
  final Color? cursorColor;
  final Color? borderColor;
  final Color? focusedBorderColor;
  final double? borderWidth;
  final double? borderRadius;
  final FocusNode? focusNode;
  final TextInputAction? textInputAction;
  final int? maxLine, maxLength, minLine;
  final TextInputType? textInputType;
  final bool? obscureText;
  final String? obscureTextCharacter;
  final bool enablePasswordToggle;
  final bool? autoFocus;
  final bool readOnly;
  final bool? enabled;
  final bool? enableSuggestions;
  final ValueChanged<String>? onChanged;
  final ValueChanged? onFieldSubmit;
  final String? Function(String? value)? validator;
  final String? hintText;
  final String? errorText;
  final Widget? prefixIcon;
  final String? prefixText;
  final TextStyle? prefixTextStyle;
  final TextStyle? titleStyle;
  final TextStyle? textStyle;
  final TextStyle? hintTextStyle;
  final TextAlign? textAlign;
  final bool isMaxLengthShow;
  final List<String>? autoFillHintList;
  final bool isFillColorShow;
  final VoidCallback? onEditingComplete;
  final GlobalKey<FormFieldState>? formFieldKey;

  final String? countryCode;
  final String? dialCode;
  final bool showCountryCode;
  final bool showFlag;
  final bool countryCodeChangeable;
  final Function(String? iso, String? dial)? onCountryChanged;

  const AppTextField({
    super.key,
    this.layout = AppTextFieldLayout.normal,
    this.textFieldType = AppTextFieldType.normal,
    this.errorText,
    this.enabled,
    this.enableSuggestions = true,
    this.readOnly = false,
    this.textCapitalization = TextCapitalization.words,
    this.inputFormatters,
    this.containerHeight,
    this.focusNode,
    this.maxLine,
    this.maxLength,
    this.fillColor = AppColor.whiteColor,
    this.cursorColor,
    this.textInputType,
    this.isMaxLengthShow = false,
    this.title,
    this.titleSuffixWidget,
    this.validator,
    this.obscureText = false,
    this.obscureTextCharacter = "*",
    this.enablePasswordToggle = false,
    this.textController,
    this.onFieldSubmit,
    this.hintTextColor,
    this.suffixIcon,
    this.onChanged,
    this.textInputAction,
    this.titleStyle,
    this.textStyle,
    this.hintTextStyle,
    this.hintText,
    this.autoFocus,
    this.prefixIcon,
    this.prefixText,
    this.prefixTextStyle,
    this.borderColor,
    this.focusedBorderColor,
    this.borderWidth,
    this.borderRadius,
    this.textAlign,
    this.onTap,
    this.isFillColorShow = true,
    this.initialValue,
    this.autoFillHintList = const [],
    this.minLine,
    this.padding,
    this.onEditingComplete,
    this.formFieldKey,
    // mobile
    this.countryCode,
    this.dialCode,
    this.showCountryCode = true,
    this.showFlag = true,
    this.countryCodeChangeable = false,
    this.onCountryChanged,
  });

  /// 📱 Named constructor
  const AppTextField.mobile({
    super.key,
    this.layout = AppTextFieldLayout.mobile,
    this.textFieldType = AppTextFieldType.normal,
    // mobile
    this.countryCode,
    this.dialCode,
    this.showCountryCode = true,
    this.showFlag = true,
    this.countryCodeChangeable = true,
    this.onCountryChanged,
    this.errorText,
    this.enabled,
    this.enableSuggestions = true,
    this.readOnly = false,
    this.textCapitalization = TextCapitalization.words,
    this.inputFormatters,
    this.containerHeight,
    this.focusNode,
    this.maxLine,
    this.maxLength,
    this.fillColor = AppColor.whiteColor,
    this.cursorColor,
    this.textInputType = TextInputType.number,
    this.isMaxLengthShow = false,
    this.title,
    this.titleSuffixWidget,
    this.validator,
    this.obscureText = false,
    this.obscureTextCharacter = "*",
    this.enablePasswordToggle = false,
    this.textController,
    this.onFieldSubmit,
    this.hintTextColor,
    this.suffixIcon,
    this.onChanged,
    this.textInputAction,
    this.titleStyle,
    this.textStyle,
    this.hintTextStyle,
    this.hintText,
    this.autoFocus,
    this.prefixIcon,
    this.prefixText,
    this.prefixTextStyle,
    this.borderColor,
    this.focusedBorderColor,
    this.borderWidth,
    this.borderRadius,
    this.textAlign,
    this.onTap,
    this.isFillColorShow = true,
    this.initialValue,
    this.autoFillHintList = const [],
    this.minLine,
    this.padding,
    this.onEditingComplete,
    this.formFieldKey,
  });

  /// Password field
  const AppTextField.password({
    Key? key,
    AppTextFieldType textFieldType = AppTextFieldType.normal,
    String? title,
    String? hintText,
    TextEditingController? textController,
    FocusNode? focusNode,
    String? Function(String?)? validator,
    TextInputAction? textInputAction,
    Widget? prefixIcon,
    ValueChanged? onFieldSubmit,
  }) : this(
         key: key,
         enablePasswordToggle: true,
         textFieldType: textFieldType,
         title: title,
         hintText: hintText,
         textController: textController,
         focusNode: focusNode,
         validator: validator,
         textInputAction: textInputAction,
         textCapitalization: TextCapitalization.sentences,
         prefixIcon: prefixIcon,
         obscureText: true,
         onFieldSubmit: onFieldSubmit,
         enableSuggestions: false,
       );

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  FocusNode? _focusNode;
  late TextEditingController _controller;

  late bool _obscureText;

  bool _isFocused = false;
  bool _isEmpty = true;

  FocusNode focusNodeTemp = FocusNode();
  Color _defaultBorderColor = AppColor.borderColor;
  Color _defaultFocusedBorderColor = AppColor.primaryBg;
  double _defaultBorderWidth = 1;
  double _defaultBorderRadius = 16;
  String? _selectedCountryCode;
  String? _selectedDialCode;

  @override
  void initState() {
    super.initState();

    _focusNode = widget.focusNode;
    _controller = widget.textController ?? TextEditingController();
    _obscureText = widget.obscureText ?? false;

    _isEmpty = _controller.text.isEmpty;

    _focusNode?.addListener(_handleFocusChange);
    _controller.addListener(_handleTextChange);

    _defaultBorderColor = widget.borderColor ?? _defaultBorderColor;
    _defaultFocusedBorderColor =
        widget.focusedBorderColor ?? _defaultFocusedBorderColor;
    _defaultBorderWidth = widget.borderWidth ?? _defaultBorderWidth;
    _defaultBorderRadius = widget.borderRadius ?? _defaultBorderRadius;

    _selectedCountryCode = widget.countryCode ?? Const.defaultCountryCode;
    _selectedDialCode = widget.dialCode ?? Const.defaultCountryDialCode;
  }

  @override
  void dispose() {
    _focusNode?.removeListener(_handleFocusChange);
    _controller.removeListener(_handleTextChange);

    if (widget.focusNode == null) _focusNode?.dispose();
    if (widget.textController == null) _controller.dispose();

    super.dispose();
  }

  void _handleFocusChange() {
    setState(() {
      _isFocused = _focusNode?.hasFocus ?? false;
    });
  }

  void _handleTextChange() {
    setState(() {
      _isEmpty = _controller.text.trim().isEmpty;
    });
  }

  Color? get _currentFillColor {
    if (widget.readOnly) {
      return widget.fillColor?.withValues(alpha: 0.5);
    }
    if (_isFocused) {
      return widget.fillColor;
    } else if (_isEmpty) {
      return widget.fillColor?.withValues(alpha: 0.5);
    } else {
      return widget.fillColor;
    }
  }

  Color get _currentBorderColor {
    final isDisabled = widget.enabled == false;
    // final isDisabled = widget.readOnly || widget.enabled == false;

    if (isDisabled) {
      return _defaultBorderColor;
    }

    return (_isFocused || !_isEmpty)
        ? _defaultFocusedBorderColor
        : _defaultBorderColor;
  }

  @override
  void didUpdateWidget(covariant AppTextField oldWidget) {
    if (oldWidget.obscureText != widget.obscureText) {
      _obscureText = widget.obscureText ?? false;
    }
    if (oldWidget.countryCode != widget.countryCode) {
      _selectedCountryCode = widget.countryCode ?? Const.defaultCountryCode;
    }
    if (oldWidget.dialCode != widget.dialCode) {
      _selectedDialCode = widget.dialCode ?? Const.defaultCountryDialCode;
    }

    if (oldWidget.focusNode != widget.focusNode) {
      _focusNode?.removeListener(_handleFocusChange);
      _focusNode = widget.focusNode;
      _focusNode?.addListener(_handleFocusChange);
      _isFocused = _focusNode?.hasFocus ?? false;
    }

    if (oldWidget.textController != widget.textController) {
      _controller.removeListener(_handleTextChange);
      _controller = widget.textController ?? TextEditingController();
      _controller.addListener(_handleTextChange);
      _isEmpty = _controller.text.trim().isEmpty;
    }

    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeader(),
        widget.layout == AppTextFieldLayout.mobile
            ? _buildMobileRow(context)
            : _buildTextField(context),
      ],
    );
  }

  Widget _buildHeader() {
    if (widget.title == null) return const SizedBox.shrink();

    return TextFieldHeader(
      textFieldType: widget.textFieldType,
      title: widget.title!,
      titleStyle: widget.titleStyle,
      subTitleWidget: widget.titleSuffixWidget,
    );
  }

  Widget _buildMobileRow(BuildContext context) {
    return _buildTextField(
      context,
      countryPrefix: widget.showCountryCode
          ? _buildCountryPicker(context)
          : null,
    );
  }

  Widget _buildCountryPicker(BuildContext context) {
    return AbsorbPointer(
      absorbing: !widget.countryCodeChangeable,
      child: CountryCodePicker(
        enabled: widget.countryCodeChangeable,
        onChanged: (e) {
          setState(() {
            _selectedCountryCode = e.code;
            _selectedDialCode = e.dialCode;
          });
          widget.onCountryChanged?.call(e.code, e.dialCode);
        },
        flagWidth: 38,
        builder: (countryCode) {
          return Padding(
            padding: const EdgeInsetsDirectional.only(start: 16, end: 12),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  height: 20,
                  width: 20,
                  decoration: const BoxDecoration(shape: BoxShape.circle),
                  clipBehavior: Clip.antiAlias,
                  child: Image.asset(
                    countryCode?.flagUri ?? "",
                    package: 'country_code_picker',
                    fit: BoxFit.fill,
                  ),
                ),
                const SizedBox(width: 4),
                const Icon(Icons.keyboard_arrow_down_rounded, size: 20),
                const SizedBox(width: 12),
                Container(height: 24, width: 1, color: AppColor.borderColor),
              ],
            ),
          );
        },
        initialSelection: widget.countryCode,
        padding: EdgeInsetsDirectional.only(end: 1),
        margin: EdgeInsetsDirectional.only(end: 2),
        textStyle: widget.textStyle ?? TextStyles.textLgMedium,
        searchDecoration: const InputDecoration(
          border: OutlineInputBorder(),
          contentPadding: EdgeInsets.zero,
        ),
        searchPadding: const EdgeInsetsDirectional.only(
          start: 24,
          end: 24,
          bottom: 16,
        ),
        showCountryOnly: false,
        dialogSize: Size(
          MediaQuery.of(context).size.width - 50,
          MediaQuery.of(context).size.height - 250,
        ),
        showOnlyCountryWhenClosed: false,
        alignLeft: false,
        showFlag: widget.showFlag,
      ),
    );
  }

  Widget _buildTextField(BuildContext context, {Widget? countryPrefix}) {
    final theme = Theme.of(context);
    final bool shouldUseInitialValue =
        widget.initialValue != null && widget.textController == null;

    String? effectiveHintText = widget.hintText;
    String? effectivePrefixText = widget.prefixText;

    if (widget.layout == AppTextFieldLayout.mobile && widget.showCountryCode) {
      final dialCode = "($_selectedDialCode) - ";
      if (_isFocused || !_isEmpty) {
        effectivePrefixText = dialCode;
        effectiveHintText = widget.hintText;
      } else {
        effectivePrefixText = null;
        effectiveHintText = "$dialCode${widget.hintText ?? ''}";
      }
    }

    return InkWell(
      splashColor: AppColor.transparentColor,
      highlightColor: AppColor.transparentColor,
      splashFactory: NoSplash.splashFactory,
      focusColor: AppColor.whiteColor,
      onTap: () {
        // if (widget.focusNode != null) {
        //   widget.focusNode?.requestFocus();
        // } else {
        //   focusNodeTemp.requestFocus();
        // }
        if (widget.onTap != null) {
          widget.onTap!();
        }
      },
      child: IgnorePointer(
        ignoring: widget.readOnly,
        child: AnimatedContainer(
          curve: Curves.fastOutSlowIn,
          duration: const Duration(milliseconds: 250),
          height: widget.containerHeight,
          decoration: widget.containerHeight != null
              ? BoxDecoration(
                  color: _currentFillColor,
                  borderRadius: BorderRadius.circular(_defaultBorderRadius),
                  border: Border.all(
                    width: _defaultBorderWidth,
                    color: widget.borderColor ?? _defaultBorderColor,
                  ),
                )
              : null,
          child: Center(
            child: AnimatedTheme(
              data: theme.copyWith(
                colorScheme: theme.colorScheme.copyWith(
                  onSurface: AppColor.blackColor,
                ),
              ),
              child: TextFormField(
                key: widget.formFieldKey,
                autocorrect: false,
                enableSuggestions: widget.enableSuggestions ?? true,
                enabled: widget.enabled,
                validator: widget.validator,
                initialValue: shouldUseInitialValue
                    ? widget.initialValue
                    : null,
                cursorColor: widget.cursorColor,
                cursorHeight: 16,
                autofillHints: widget.autoFillHintList,
                textCapitalization: widget.textCapitalization,
                readOnly: widget.readOnly,
                focusNode: widget.focusNode,
                obscureText: _obscureText,
                obscuringCharacter: widget.obscureTextCharacter ?? "•",
                style: widget.textStyle ?? TextStyles.textMdMedium,
                textAlignVertical: TextAlignVertical.center,
                autofocus: widget.autoFocus ?? false,
                textAlign: widget.textAlign ?? TextAlign.start,
                maxLines: widget.maxLine ?? 1,
                onFieldSubmitted: widget.onFieldSubmit,
                controller: shouldUseInitialValue ? null : _controller,
                inputFormatters: [
                  if (widget.layout == AppTextFieldLayout.mobile)
                    PhoneInputFormatter(
                      defaultCountryCode: _selectedCountryCode ?? 'IE',
                      allowEndlessPhone: false,
                    ),
                  ...?widget.inputFormatters?.where(
                    (f) => f is! PhoneInputFormatter,
                  ),
                ],
                maxLength: widget.maxLength,
                buildCounter: widget.isMaxLengthShow
                    ? null
                    : (
                        BuildContext context, {
                        required int currentLength,
                        required int? maxLength,
                        required bool isFocused,
                      }) {
                        return null; // This removes the counter text
                      },
                minLines: widget.minLine,
                decoration: InputDecoration(
                  constraints: widget.containerHeight != null
                      ? BoxConstraints(maxHeight: widget.containerHeight ?? 0)
                      : null,
                  filled: widget.isFillColorShow,
                  isDense: true,
                  hoverColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  errorText: widget.errorText,
                  counterStyle: const TextStyle(color: Colors.black),
                  border: widget.containerHeight != null
                      ? InputBorder.none
                      : OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                            _defaultBorderRadius,
                          ),
                          borderSide: BorderSide(
                            width: _defaultBorderWidth,
                            color: _currentBorderColor,
                          ),
                        ),
                  enabledBorder: widget.containerHeight != null
                      ? InputBorder.none
                      : OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                            _defaultBorderRadius,
                          ),
                          borderSide: BorderSide(
                            width: _defaultBorderWidth,
                            color: _currentBorderColor,
                          ),
                        ),
                  disabledBorder: widget.containerHeight != null
                      ? InputBorder.none
                      : OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                            _defaultBorderRadius,
                          ),
                          borderSide: BorderSide(
                            width: _defaultBorderWidth,
                            color: _currentBorderColor,
                          ),
                        ),
                  focusedBorder: widget.containerHeight != null
                      ? InputBorder.none
                      : OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                            _defaultBorderRadius,
                          ),
                          borderSide: BorderSide(
                            width: _defaultBorderWidth,
                            color:
                                widget.focusedBorderColor ??
                                _defaultFocusedBorderColor,
                          ),
                        ),
                  focusedErrorBorder: widget.containerHeight != null
                      ? InputBorder.none
                      : OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                            _defaultBorderRadius,
                          ),
                          borderSide: BorderSide(
                            width: _defaultBorderWidth,
                            color: widget.borderColor ?? AppColor.errorColor,
                          ),
                        ),
                  errorBorder: widget.containerHeight != null
                      ? InputBorder.none
                      : OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                            _defaultBorderRadius,
                          ),
                          borderSide: BorderSide(
                            width: _defaultBorderWidth,
                            color: widget.borderColor ?? AppColor.errorColor,
                          ),
                        ),
                  contentPadding: widget.containerHeight != null
                      ? EdgeInsets.symmetric(horizontal: 16)
                      : widget.padding ??
                            EdgeInsets.symmetric(horizontal: 8, vertical: 14),
                  errorStyle: TextStyles.textLgRegular.copyWith(
                    color: AppColor.errorColor,
                  ),
                  errorMaxLines: 5,
                  fillColor: _currentFillColor,
                  hintText: effectiveHintText ?? "",
                  hintStyle: widget.hintTextStyle ?? TextStyles.textLgRegular,
                  prefixIcon: countryPrefix ?? widget.prefixIcon,
                  // prefix: widget.prefixIcon,
                  prefixText: effectivePrefixText,
                  prefixStyle:
                      widget.prefixTextStyle ??
                      widget.textStyle ??
                      TextStyles.textSmMedium.copyWith(
                        color: AppColor.blackColor,
                      ),
                  suffixIcon: widget.enablePasswordToggle
                      ? IconButton(
                          onPressed: () {
                            setState(() {
                              _obscureText = !_obscureText;
                            });
                          },
                          icon: Icon(
                            _obscureText
                                ? Icons.visibility_off_rounded
                                : Icons.visibility_rounded,
                          ),
                        )
                      : widget.suffixIcon,
                ),
                onChanged: (val) {
                  if (widget.onChanged != null) {
                    widget.onChanged!(val);
                  }
                },
                onTap: widget.onTap,
                onSaved: (value) {
                  value = widget.textController!.text;
                },
                onEditingComplete: widget.onEditingComplete,
                textInputAction: widget.textInputAction,
                keyboardType: widget.textInputType,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class TextFieldHeader extends StatelessWidget {
  final String title;
  final Widget? subTitleWidget;
  final TextStyle? titleStyle;
  final AppTextFieldType textFieldType;

  const TextFieldHeader({
    super.key,
    required this.title,
    this.titleStyle,
    this.subTitleWidget,
    this.textFieldType = AppTextFieldType.normal,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Expanded(
            child: Text.rich(
              TextSpan(
                text: title,
                children: [
                  TextSpan(
                    text: switch (textFieldType) {
                      AppTextFieldType.normal => "",

                      AppTextFieldType.required => " *",

                      AppTextFieldType.optional => " (Optional)",
                    },
                    style: TextStyles.textSmRegular.copyWith(
                      color: AppColor.errorColor,
                    ),
                  ),
                ],
              ),
              style: titleStyle ?? TextStyles.textSmRegular,
            ),
          ),
          subTitleWidget ?? const SizedBox.shrink(),
        ],
      ),
    );
  }
}
