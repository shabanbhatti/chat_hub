String? passwordValidator(String? value) {
  if (value == null || value.isEmpty) {
    return 'Password is required';
  }

  final hasUppercase = RegExp(r'[A-Z]');

  final hasNumber = RegExp(r'[0-9]');
  final hasMinLength = value.length >= 8;

  if (!hasUppercase.hasMatch(value)) {
    return 'Password must contain at least one capital letter';
  }

  if (!hasNumber.hasMatch(value)) {
    return 'Password must contain at least one number';
  }

  if (!hasMinLength) {
    return 'Password must be at least 8 characters';
  }

  return null;
}
