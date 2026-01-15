String? nameValidator(String? value) {
  if (value == null || value.isEmpty) {
    return 'Name is required';
  }

  if (value.length < 4) {
    return 'Name must be at least 4 characters';
  }

  return null;
}
