import 'package:flutter/foundation.dart';
import 'package:material_async_button/material_async_button.dart';
import 'package:material_ui/material_ui.dart';

// #region save-button
Widget saveButton(AsyncCallback save) =>
    ElevatedAsyncButton(onPressed: save, child: const Text('Save'));
// #endregion

// #region theme
Widget thickSpinner(BuildContext _) => const AsyncButtonSpinner(
  strokeWidth: 3,
  semanticsLabel: 'Please wait', // default 'Loading'
);
const theme = AsyncButtonTheme(
  loadingBuilder: thickSpinner, // top-level/static tear-off, never inline
  maintainSize: true, // keep idle size, no width jump
  minLoadingDuration: Duration(milliseconds: 300), // anti-flicker floor
  disableWhileLoading: true, // opt-in: disabled look while busy
);
// #endregion

void controllerTrigger() {
  // #region controller
  final controller = AsyncButtonController(); // dispose like ChangeNotifier
  Widget submitButton(AsyncCallback submit) => ElevatedAsyncButton(
    controller: controller,
    onPressed: submit,
    child: const Text('Submit'),
  );
  controller.trigger();
  // #endregion
}

// #region custom-builder
Widget goButton(AsyncCallback doWork) => AsyncButton(
  onPressed: doWork,
  builder: (context, child, callback, isLoading) =>
      InkWell(onTap: callback, child: child),
  child: const Text('Go'),
);
// #endregion
