part of '../../material_async_button.dart';

/// Async-aware [ElevatedButton]. While `onPressed` is running the label is
/// swapped for the loading widget.
final class ElevatedAsyncButton extends AsyncStandardMaterialButton {
  /// Mirrors [ElevatedButton.new].
  const new({
    required super.onPressed,
    required super.child,
    super.onLongPress,
    super.onHover,
    super.onFocusChange,
    super.style,
    super.focusNode,
    super.autofocus,
    super.clipBehavior,
    super.statesController,
    super.isSelected,
    super.enabled,
    super.controller,
    super.loadingBuilder,
    super.transitionBuilder,
    super.maintainSize,
    super.minLoadingDuration,
    super.disableWhileLoading,
    super.key,
  });

  /// Mirrors [ElevatedButton.icon]. The loading widget replaces `label` and
  /// drops `icon`, unless `maintainSize` is set — then `icon` stays.
  const new icon({
    required super.onPressed,
    required super.icon,
    required Widget label,
    super.onLongPress,
    super.onHover,
    super.onFocusChange,
    super.style,
    super.focusNode,
    super.autofocus,
    super.clipBehavior = .none,
    super.statesController,
    super.isSelected,
    super.enabled,
    super.iconAlignment,
    super.controller,
    super.loadingBuilder,
    super.transitionBuilder,
    super.maintainSize,
    super.minLoadingDuration,
    super.disableWhileLoading,
    super.key,
  }) : super(child: label);

  @override
  Widget _buildButton({
    required VoidCallback? onPressed,
    required VoidCallback? onLongPress,
    required Widget child,
  }) {
    return ElevatedButton(
      onPressed: onPressed,
      onLongPress: onLongPress,
      onHover: onHover,
      onFocusChange: onFocusChange,
      style: style,
      focusNode: focusNode,
      autofocus: autofocus,
      clipBehavior: clipBehavior,
      statesController: statesController,
      isSelected: isSelected,
      child: child,
    );
  }

  @override
  Widget _buildIconButton({
    required VoidCallback? onPressed,
    required VoidCallback? onLongPress,
    required Widget? icon,
    required Widget label,
  }) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      onLongPress: onLongPress,
      onHover: onHover,
      onFocusChange: onFocusChange,
      style: style,
      focusNode: focusNode,
      autofocus: autofocus,
      clipBehavior: clipBehavior,
      statesController: statesController,
      isSelected: isSelected,
      iconAlignment: _iconAlignment,
      icon: icon,
      label: label,
    );
  }
}
