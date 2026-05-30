class Validators {
  Validators._();

  static String? phoneNumber(String? value) {
    if (value == null || value.trim().isEmpty) return 'Le numéro est requis';
    final digits = value.replaceAll(RegExp(r'\D'), '');
    if (digits.length < 8) return 'Numéro invalide';
    return null;
  }

  static String? required(String? value, [String fieldName = 'Ce champ']) {
    if (value == null || value.trim().isEmpty) return '$fieldName est requis';
    return null;
  }

  static String? minLength(String? value, int min) {
    if (value == null || value.trim().length < min) return 'Minimum $min caractères requis';
    return null;
  }
}
