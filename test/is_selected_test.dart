import 'package:checks/checks.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_async_button/material_async_button.dart';
import 'package:material_ui/material_ui.dart';

import '_helpers.dart';

const _label = Text('Save');
const _icon = Icon(Icons.save);

typedef _Build = Widget Function(AsyncCallback onPressed, {bool? isSelected});

final Map<String, _Build> _constructors = {
  'ElevatedAsyncButton.new': (onPressed, {isSelected}) => ElevatedAsyncButton(
    onPressed: onPressed,
    isSelected: isSelected,
    child: _label,
  ),
  'ElevatedAsyncButton.icon': (onPressed, {isSelected}) =>
      ElevatedAsyncButton.icon(
        onPressed: onPressed,
        isSelected: isSelected,
        icon: _icon,
        label: _label,
      ),
  'FilledAsyncButton.new': (onPressed, {isSelected}) => FilledAsyncButton(
    onPressed: onPressed,
    isSelected: isSelected,
    child: _label,
  ),
  'FilledAsyncButton.tonal': (onPressed, {isSelected}) =>
      FilledAsyncButton.tonal(
        onPressed: onPressed,
        isSelected: isSelected,
        child: _label,
      ),
  'FilledAsyncButton.icon': (onPressed, {isSelected}) => FilledAsyncButton.icon(
    onPressed: onPressed,
    isSelected: isSelected,
    icon: _icon,
    label: _label,
  ),
  'FilledAsyncButton.tonalIcon': (onPressed, {isSelected}) =>
      FilledAsyncButton.tonalIcon(
        onPressed: onPressed,
        isSelected: isSelected,
        icon: _icon,
        label: _label,
      ),
  'OutlinedAsyncButton.new': (onPressed, {isSelected}) => OutlinedAsyncButton(
    onPressed: onPressed,
    isSelected: isSelected,
    child: _label,
  ),
  'OutlinedAsyncButton.icon': (onPressed, {isSelected}) =>
      OutlinedAsyncButton.icon(
        onPressed: onPressed,
        isSelected: isSelected,
        icon: _icon,
        label: _label,
      ),
};

bool? _innerIsSelected(WidgetTester tester) => tester
    .widget<ButtonStyleButton>(find.bySubtype<ButtonStyleButton>())
    .isSelected;

void main() {
  group('isSelected reaches the Material button', () {
    for (final MapEntry(key: name, value: build) in _constructors.entries) {
      testWidgets('$name while idle and loading', (tester) async {
        final (:onPressed, :completer) = pendingPress();
        await tester.pumpWidget(pumpHost(build(onPressed, isSelected: true)));
        check(_innerIsSelected(tester)).equals(true);
        await tapIntoLoading(tester, find.bySubtype<ButtonStyleButton>());
        check(find.byType(AsyncButtonSpinner)).findsOne;
        check(_innerIsSelected(tester)).equals(true);
        completer.complete();
        await tester.pumpAndSettle();
      });

      testWidgets('$name leaves it null when omitted', (tester) async {
        await tester.pumpWidget(pumpHost(build(() async {})));
        check(_innerIsSelected(tester)).isNull;
      });
    }
  });
}
