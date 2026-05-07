// ignore_for_file: unused_field, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:justpay/core/icons/app_icons.dart';
import 'package:justpay/core/theme/app_text_styles.dart';
import 'package:justpay/core/theme/app_theme.dart';
import 'package:justpay/core/widgets/borders/outline_shadow_input_border.dart';

class TextFieldWidget extends StatefulWidget {
  final Key? key;
  final TextEditingController controller;
  final FocusNode focusNode;
  final Function(String?)? onChanged;
  final void Function()? onSuffixIconPressed;
  final Function? onFocus;
  final Function? onUnfocus;
  final String? Function(String?)? validator;
  final bool enableSuggestions;
  final bool autocorrect;

  final bool isEnabled;
  final List<TextInputFormatter>? inputFormatters;

  final bool readOnly;
  final int? maxLines;
  final int? maxLength;
  final String? hint;
  final String? errorText;
  final bool autofocus;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;

  final String? label;
  final String? helperText;

  final Widget? suffixIcon;
  final String? suffixText;

  final String obscuringCharacter;
  final bool? obscureText;
  final String? obscureSwitcherLabel;

  final ToolbarOptions? toolbarOptions;
  final EditableTextContextMenuBuilder? contextMenuBuilder;

  TextFieldWidget({
    this.key,
    required this.controller,
    required this.focusNode,
    this.onChanged,
    this.onSuffixIconPressed,
    this.onFocus,
    this.onUnfocus,
    this.validator,
    this.enableSuggestions = true,
    this.autocorrect = true,
    //
    this.isEnabled = true,
    this.inputFormatters,
    //
    this.readOnly = false,
    this.maxLines,
    this.maxLength,
    this.hint,
    this.errorText,
    this.autofocus = false,
    this.keyboardType,
    this.textInputAction,
    //
    this.label,
    this.helperText,
    this.suffixIcon,
    this.suffixText,
    //
    this.obscuringCharacter = '•',
    this.obscureText,
    this.obscureSwitcherLabel,
    //
    this.toolbarOptions,
    this.contextMenuBuilder,
  });

  @override
  _TextFieldWidgetState createState() => _TextFieldWidgetState();
}

class _TextFieldWidgetState extends State<TextFieldWidget> {
  late Color _labelColor;
  late Color _helperTextColor;
  late Color _suffixColor;

  final _borderRadius = BorderRadius.circular(10.0);
  final _gapPadding = 8.0;
  bool _obscureText = false;

  @override
  void initState() {
    _labelColor = Colors.transparent;
    _helperTextColor = Colors.transparent;
    _suffixColor = Colors.transparent;

    widget.focusNode.addListener(() {
      if (widget.focusNode.hasFocus)
        setState(() {
          if (widget.onFocus != null) widget.onFocus!();
          _onFocused();
        });
      else
        setState(() {
          if (widget.onUnfocus != null) widget.onUnfocus!();
          widget.isEnabled ? _onEnabled() : _onDisabled();
        });
    });

    /// Keeps local state of obscuration.
    _obscureText = widget.obscureText != null;

    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncStateColors();
  }

  @override
  void didUpdateWidget(covariant TextFieldWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.isEnabled != widget.isEnabled ||
        oldWidget.focusNode != widget.focusNode) {
      _syncStateColors();
    }
  }

  @override
  void dispose() {
    super.dispose();
  }

  void _syncStateColors() {
    if (widget.focusNode.hasFocus) {
      _onFocused();
      return;
    }

    widget.isEnabled ? _onEnabled() : _onDisabled();
  }

  /// States for labels and helper text.
  void _onDisabled() {
    final colors = context.appColors;
    _labelColor = colors.borderPrimary;
    _helperTextColor = colors.borderPrimary;
    _suffixColor = colors.borderPrimary;
  }

  void _onEnabled() {
    final colors = context.appColors;
    _labelColor = colors.textSecondary;
    _helperTextColor = colors.textMuted;
    _suffixColor = colors.textSecondary;
  }

  void _onFocused() {
    final colors = context.appColors;
    _labelColor = colors.accent;
    _helperTextColor = colors.textSecondary;
    _suffixColor = colors.textPrimary;
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            /// Main label at left.
            widget.label != null
                ? Text(widget.label!,
                    style: AppTextStyles.caption.copyWith(color: _labelColor))
                : const SizedBox(),
          ],
        ),
        const SizedBox(height: 6.0),
        TextFormField(
          contextMenuBuilder: (context, editableTextState) {
            return AdaptiveTextSelectionToolbar.buttonItems(
              anchors: editableTextState.contextMenuAnchors,
              buttonItems: editableTextState.contextMenuButtonItems,
            );
          },
          toolbarOptions: widget.toolbarOptions,
          obscureText: _obscureText,
          obscuringCharacter: widget.obscuringCharacter,
          minLines:
              1, // Pass minLines here, so widget expands automatically if text overflows.
          maxLines: _obscureText ? 1 : widget.maxLines,
          autocorrect: widget.autocorrect,
          enableSuggestions: widget.enableSuggestions,
          readOnly: widget.readOnly,
          inputFormatters: widget.inputFormatters,
          controller: widget.controller,
          focusNode: widget.focusNode,
          autofocus: widget.autofocus,
          enabled: widget.isEnabled,
          maxLengthEnforcement: MaxLengthEnforcement.enforced,
          cursorColor: colors.borderPrimary,
          cursorWidth: 1,
          maxLength: widget.maxLength,
          magnifierConfiguration: const TextMagnifierConfiguration(
              shouldDisplayHandlesInMagnifier: false),

          /// Text style.
          style: AppTextStyles.body,
          textInputAction: widget.textInputAction,
          keyboardType: widget.keyboardType,
          onChanged: widget.onChanged,
          validator: widget.validator,

          decoration: InputDecoration(
            suffixText: widget.suffixText,
            suffixStyle: AppTextStyles.body.copyWith(color: _suffixColor),
            suffixIcon: widget.suffixIcon,
            helperText: widget.helperText,
            helperStyle:
                AppTextStyles.caption.copyWith(color: _helperTextColor),
            errorText: widget.errorText,
            errorStyle: AppTextStyles.caption.copyWith(color: colors.danger),
            hintText: widget.hint,
            hintStyle: AppTextStyles.body.copyWith(color: colors.textMuted),
            prefix:
                const SizedBox(width: 16.0), // Here we emulating left padding.
            contentPadding:
                const EdgeInsets.only(right: 16.0, top: 14.0, bottom: 14.0),
            filled: true,
            fillColor: colors.background,
            disabledBorder: OutlineInputBorder(
              gapPadding: _gapPadding,
              borderRadius: _borderRadius,
              borderSide: BorderSide(color: colors.borderSecondary),
            ),
            enabledBorder: OutlineInputBorder(
              gapPadding: _gapPadding,
              borderRadius: _borderRadius,
              borderSide: BorderSide(color: colors.borderPrimary),
            ),
            focusedBorder: OutlineShadowInputBorder(
              gapPadding: _gapPadding,
              borderRadius: _borderRadius,
              borderSide: BorderSide(color: colors.accent),
              outerborderSide:
                  BorderSide(color: colors.accentSurface, width: 3),
            ),
            focusedErrorBorder: OutlineInputBorder(
              gapPadding: _gapPadding,
              borderRadius: _borderRadius,
              borderSide: BorderSide(color: colors.danger),
            ),
            errorBorder: OutlineInputBorder(
              gapPadding: _gapPadding,
              borderRadius: _borderRadius,
              borderSide: BorderSide(color: colors.danger),
            ),
          ),
        ),
        if (widget.obscureText != null) ...[
          const SizedBox(height: 18.0),
          GestureDetector(
            onTap: () {
              setState(() {
                _obscureText = !_obscureText;
              });
            },
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 20.0,
                  height: 20.0,
                  decoration: BoxDecoration(
                    color: _obscureText ? colors.background : colors.accent,
                    borderRadius: BorderRadius.circular(4.0),
                    border: Border.all(
                        color:
                            _obscureText ? colors.textSecondary : colors.accent,
                        width: 1.0),
                  ),
                  child: Visibility(
                    visible: !_obscureText,
                    child: Icon(
                      AppIcons.check,
                      size: 16.0,
                      color: Theme.of(context).colorScheme.onPrimary,
                    ),
                  ),
                ),
                const SizedBox(width: 14.0),
                Text(
                  widget.obscureSwitcherLabel != null
                      ? widget.obscureSwitcherLabel!
                      : '',
                  style: AppTextStyles.caption,
                ),
              ],
            ),
          ),
        ]
      ],
    );
  }
}
