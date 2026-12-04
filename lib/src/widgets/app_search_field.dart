import 'package:aftertone/src/core/extensions/context_extensions.dart';
import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/theme/app_shapes.dart';
import 'package:aftertone/src/widgets/app_activity_indicator.dart';
import 'package:material_ui/material_ui.dart';

class AppSearchField extends StatelessWidget {
  const new({
    super.key,
    required this.controller,
    required this.hintText,
    this.onChanged,
    this.onSubmitted,
    this.submitTooltip,
    this.showSubmitButton = true,
    this.enabled = true,
    this.submitting = false,
    this.textCapitalization = TextCapitalization.none,
  });

  final TextEditingController controller;
  final String hintText;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final String? submitTooltip;
  final bool showSubmitButton;
  final bool enabled;
  final bool submitting;
  final TextCapitalization textCapitalization;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final hasSubmitButton = onSubmitted != null && showSubmitButton;
    const border = OutlineInputBorder(
      borderRadius: AppShapes.controlGroup,
      borderSide: BorderSide.none,
    );
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: controller,
      builder: (context, value, _) => TextField(
        controller: controller,
        enabled: enabled,
        textCapitalization: textCapitalization,
        textInputAction: onSubmitted == null ? null : TextInputAction.search,
        onSubmitted: submitting ? null : onSubmitted,
        onTapOutside: (_) => context.unfocusKeyboard(),
        decoration: InputDecoration(
          hintText: hintText,
          filled: true,
          fillColor: scheme.surfaceContainer,
          border: border,
          enabledBorder: border,
          disabledBorder: border,
          focusedBorder: OutlineInputBorder(
            borderRadius: AppShapes.controlGroup,
            borderSide: BorderSide(color: scheme.primary, width: 1.5),
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
          prefixIconColor: scheme.onSurfaceVariant,
          suffixIconColor: scheme.onSurfaceVariant,
          prefixIconConstraints: const BoxConstraints(
            minWidth: 52,
            minHeight: 52,
          ),
          prefixIcon: const Icon(Icons.search_rounded),
          suffixIcon: value.text.isEmpty && !hasSubmitButton
              ? null
              : Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (value.text.isNotEmpty && !hasSubmitButton)
                      IconButton(
                        tooltip: context.t.common.clearSearch,
                        icon: const Icon(Icons.close_rounded),
                        onPressed: !enabled
                            ? null
                            : () {
                                controller.clear();
                                onChanged?.call('');
                              },
                      ),
                    if (hasSubmitButton)
                      IconButton(
                        tooltip:
                            submitTooltip ??
                            MaterialLocalizations.of(context).searchFieldLabel,
                        onPressed:
                            !enabled || submitting || value.text.trim().isEmpty
                            ? null
                            : () => onSubmitted?.call(value.text),
                        icon: submitting
                            ? const AppActivityIndicator(size: 18)
                            : const Icon(Icons.arrow_forward_rounded),
                      ),
                  ],
                ),
        ),
        onChanged: onChanged,
      ),
    );
  }
}
