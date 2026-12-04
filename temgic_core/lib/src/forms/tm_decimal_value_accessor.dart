import 'package:reactive_forms/reactive_forms.dart';

/// Value accessor that accepts a comma as decimal separator.
///
/// Example: typing `12,5` is stored as `12.5`.
class TmDecimalValueAccessor extends DoubleValueAccessor {
  @override
  double? viewToModelValue(String? viewValue) {
    if (viewValue == null || viewValue.isEmpty) {
      return null;
    }

    return super.viewToModelValue(viewValue.replaceAll(',', '.'));
  }
}
