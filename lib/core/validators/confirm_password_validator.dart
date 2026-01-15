String? confirmPasswordValidator(String? value, String password) {
  if (value == null || value.isEmpty) {
    return 'Please Confirm your password';
  } else if (value != password) {
    return 'Both Password are not same';
  }

  return null;
}
