/// Tolerant JSON converters for backend fields whose wire type can vary.
///
/// The AI extraction endpoint documents `ref_min`/`ref_max`/`sort_order` as
/// numbers, while the Flutter models keep them as strings/ints. These helpers
/// avoid `type 'double' is not a subtype of type 'String?'` crashes.
library;

/// Converts a string/number JSON value to a nullable string.
///
/// Integral doubles are rendered without a trailing `.0` (`11.0` → `11`).
String? jsonToString(Object? value) {
  if (value == null) return null;
  if (value is double && value == value.roundToDouble()) {
    return value.round().toString();
  }
  return value.toString();
}

/// Converts a number/string JSON value to a nullable int.
int? jsonToInt(Object? value) {
  if (value == null) return null;
  if (value is int) return value;
  if (value is num) return value.toInt();
  return int.tryParse(value.toString());
}

/// Converts a number/string JSON value to a nullable number.
num? jsonToNum(Object? value) {
  if (value == null) return null;
  if (value is num) return value;
  return num.tryParse(value.toString());
}
