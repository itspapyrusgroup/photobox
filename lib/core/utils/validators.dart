String? validateName(String? value) {
  if (value == null || value.isEmpty) return 'Name required';

  final trimmed = value.trim();

  // Basic checks
  if (trimmed.length < 2) return 'Minimum 2 characters';
  if (trimmed.length > 70) return 'Maximum 70 characters';

  // Allow letters, spaces, apostrophes, hyphens, and accents
  if (!RegExp(r"^[\p{L} '’-]+$", unicode: true).hasMatch(trimmed)) {
    return 'Only letters, spaces, and \' -’ allowed';
  }

  // Prevent invalid patterns
  if (trimmed.startsWith(' ') ||
      trimmed.endsWith(' ') ||
      trimmed.startsWith('-') ||
      trimmed.endsWith('-') ||
      trimmed.startsWith("'") ||
      trimmed.endsWith("'")) {
    return 'Cannot start/end with space or special character';
  }

  if (RegExp(r" {2,}|'{2,}|-{2,}").hasMatch(trimmed)) {
    return 'No consecutive spaces/special characters';
  }

  return null;
}

String? validateWhatsAppNumber(String? value) {
  if (value == null || value.isEmpty) return 'WhatsApp number required';

  if (!RegExp(r'^\+?[0-9]{8,15}$').hasMatch(value)) {
    return 'Invalid format: +xxxxxxxxxx';
  }

  return null;
}

String? validateInstagramUsername(String? value) {
  if (value == null || value.isEmpty) return 'Instagram username required';

  // Pre-process the input
  final cleanedValue =
      value.trim().replaceFirst(RegExp(r'^@+'), ''); // Remove leading @ symbols

  // Check for empty after cleaning
  if (cleanedValue.isEmpty) return 'Invalid username';

  // RegExp pattern (now excludes @ in middle)
  const pattern = r'^[a-zA-Z0-9._]{1,30}$';
  if (!RegExp(pattern).hasMatch(cleanedValue)) {
    return 'Only letters, numbers, . and _';
  }

  return null;
}

String? validateEmail(String? value) {
  if (value == null || value.isEmpty) return 'Email required';

  if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
    return 'Invalid email format';
  }

  return null;
}
