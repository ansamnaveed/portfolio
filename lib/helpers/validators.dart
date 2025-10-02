import 'package:get/get.dart';

String? validateUsername(String? value) {
  if (value == null || value.isEmpty) {
    return 'Username is required';
  }

  final usernameRegExp = RegExp(r'^[a-zA-Z][a-zA-Z0-9_]{2,19}$');

  if (!usernameRegExp.hasMatch(value)) {
    return 'Username must be 3–20 characters, start with a letter,\nand contain only letters, numbers, or underscores';
  }

  return null; // Valid
}

String? validateEmail(String? value) {
  if (value == null || value.isEmpty) {
    return 'Email is required'.tr;
  }

  final emailRegExp = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  if (!emailRegExp.hasMatch(value)) {
    return 'Invalid email format'.tr;
  }

  return null; // Valid
}

String? validatePassword(String? value) {
  if (value == null || value.isEmpty) {
    return 'Password is required';
  }

  final passwordRegExp = RegExp(
    r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[\W_])[a-zA-Z\d\W_]{8,}$',
  );

  if (!passwordRegExp.hasMatch(value)) {
    return 'Password must be at least 8 characters long,\ncontain at least one uppercase letter,\none lowercase letter, one number,\nand one special character';
  }

  return null;
}

String? validatePhoneNumber(String? value) {
  if (value == null || value.isEmpty) {
    return 'Phone number is required';
  }

  final phoneRegExp = RegExp(r'^\+?[0-9]{10,15}$');

  if (!phoneRegExp.hasMatch(value)) {
    return 'Invalid phone number format';
  }

  return null; // Valid
}

String? validateName(String? value) {
  if (value == null || value.isEmpty) {
    return 'required'.tr;
  }

  final nameRegExp = RegExp(r'^[a-zA-Z\s]+$');

  if (!nameRegExp.hasMatch(value)) {
    return 'name_can_only_contain_letters_and_spaces'.tr;
  }

  return null; // Valid
}

String? validateDate(String? value) {
  if (value == null || value.isEmpty) {
    return 'Date is required';
  }

  final dateRegExp = RegExp(
    r'^(0[1-9]|[12][0-9]|3[01])/(0[1-9]|1[0-2])/\d{4}$',
  );

  if (!dateRegExp.hasMatch(value)) {
    return 'Invalid date format. Use DD/MM/YYYY';
  }

  return null; // Valid
}

String? validateTime(String? value) {
  if (value == null || value.isEmpty) {
    return 'Time is required';
  }

  final timeRegExp = RegExp(r'^(0[0-9]|1[0-9]|2[0-3]):([0-5][0-9])$');

  if (!timeRegExp.hasMatch(value)) {
    return 'Invalid time format. Use HH:MM (24-hour format)';
  }

  return null; // Valid
}

String? validateURL(String? value) {
  if (value == null || value.isEmpty) {
    return 'URL is required';
  }

  final uri = Uri.tryParse(value);
  if (uri == null || (!uri.hasScheme || !uri.host.contains('.'))) {
    return 'Invalid URL format';
  }

  return null;
}

String? validateCreditCard(String? value) {
  if (value == null || value.isEmpty) {
    return 'Credit card number is required';
  }

  final creditCardRegExp = RegExp(
    r'^(?:4[0-9]{12}(?:[0-9]{3})?|5[1-5][0-9]{14}|6(?:011|5[0-9]{2})[0-9]{12}|3[47][0-9]{13}|3(?:0[0-5]|[68][0-9])[0-9]{11}|7[0-9]{15})$',
  );

  if (!creditCardRegExp.hasMatch(value)) {
    return 'Invalid credit card number format';
  }

  return null;
}

String? validatePostalCode(String? value) {
  if (value == null || value.isEmpty) {
    return 'Postal code is required';
  }

  final postalCodeRegExp = RegExp(r'^\d{5}(-\d{4})?$');

  if (!postalCodeRegExp.hasMatch(value)) {
    return 'Invalid postal code format';
  }

  return null; // Valid
}

String? validateIBAN(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'IBAN is required';
  }

  final iban = value.replaceAll(' ', '').toUpperCase();

  // IBAN format: 2-letter country code, 2-digit checksum, followed by 11–30 alphanumeric characters.
  final ibanRegExp = RegExp(r'^[A-Z]{2}[0-9]{2}[A-Z0-9]{11,30}$');
  if (!ibanRegExp.hasMatch(iban)) {
    return 'IBAN must start with a 2-letter country code,\n'
        'followed by a 2-digit checksum,\n'
        'and contain 11 to 30 alphanumeric characters.\n'
        'Only uppercase letters (A–Z), numbers (0–9), and no spaces are allowed.';
  }

  // Rearranged IBAN: move first 4 characters to the end for checksum calculation
  final rearranged = iban.substring(4) + iban.substring(0, 4);

  // Convert letters to numbers (A=10 to Z=35)
  String numericIban = '';
  for (final char in rearranged.split('')) {
    numericIban += RegExp(r'[A-Z]').hasMatch(char)
        ? (char.codeUnitAt(0) - 55).toString()
        : char;
  }

  // Check IBAN using MOD-97 algorithm
  final ibanInt = BigInt.parse(numericIban);
  if (ibanInt % BigInt.from(97) != BigInt.one) {
    return 'Invalid IBAN checksum.\n'
        'Please make sure your IBAN is typed correctly,\n'
        'including the country code and check digits.';
  }

  return null; // Valid
}

String? validateSwiftCode(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'SWIFT code is required';
  }

  final code = value.trim().toUpperCase();

  // Total length check: 8 or 11 characters
  if (code.length != 8 && code.length != 11) {
    return 'SWIFT code must be either 8 or 11 characters long';
  }

  // Validate each segment step-by-step
  final bankCode = code.substring(0, 4);
  final countryCode = code.substring(4, 6);
  final locationCode = code.substring(6, 8);
  final branchCode = code.length == 11 ? code.substring(8, 11) : null;

  final letterOnly = RegExp(r'^[A-Z]+$');
  final alphanumeric = RegExp(r'^[A-Z0-9]+$');

  if (!letterOnly.hasMatch(bankCode)) {
    return 'Bank code (first 4 characters) must contain only uppercase letters (A-Z)';
  }

  if (!letterOnly.hasMatch(countryCode)) {
    return 'Country code (characters 5-6) must contain only uppercase letters (A-Z)';
  }

  if (!alphanumeric.hasMatch(locationCode)) {
    return 'Location code (characters 7-8) must contain only uppercase letters and digits (A-Z, 0-9)';
  }

  if (branchCode != null && !alphanumeric.hasMatch(branchCode)) {
    return 'Branch code (last 3 characters) must contain only uppercase letters and digits (A-Z, 0-9)';
  }

  return null; // Valid
}

String? validateAddress(String? value) {
  if (value == null || value.isEmpty) {
    return 'Address is required';
  }

  final addressRegExp = RegExp(r'^[a-zA-Z0-9\s,.-]+$');

  if (!addressRegExp.hasMatch(value)) {
    return 'Invalid address format';
  }

  return null; // Valid
}

String? validateCity(String? value) {
  if (value == null || value.isEmpty) {
    return 'City is required';
  }

  final cityRegExp = RegExp(r'^[a-zA-Z\s]+$');

  if (!cityRegExp.hasMatch(value)) {
    return 'City can only contain letters and spaces';
  }

  return null; // Valid
}

String? validateState(String? value) {
  if (value == null || value.isEmpty) {
    return 'State is required';
  }

  final stateRegExp = RegExp(r'^[a-zA-Z\s]+$');

  if (!stateRegExp.hasMatch(value)) {
    return 'State can only contain letters and spaces';
  }

  return null; // Valid
}

String? validateCountry(String? value) {
  if (value == null || value.isEmpty) {
    return 'Country is required';
  }

  final countryRegExp = RegExp(r'^[a-zA-Z\s]+$');

  if (!countryRegExp.hasMatch(value)) {
    return 'Country can only contain letters and spaces';
  }

  return null; // Valid
}

String? validateZipCode(String? value) {
  if (value == null || value.isEmpty) {
    return 'Zip code is required';
  }

  final zipCodeRegExp = RegExp(r'^\d{5}(-\d{4})?$');

  if (!zipCodeRegExp.hasMatch(value)) {
    return 'Invalid zip code format';
  }

  return null; // Valid
}

String? validateConfirmPassword(String? password, String? confirmPassword) {
  if (confirmPassword == null || confirmPassword.isEmpty) {
    return 'Confirm password is required';
  }

  if (password != confirmPassword) {
    return 'Passwords do not match';
  }

  return null; // Valid
}

String? validateAge(String? value) {
  if (value == null || value.isEmpty) {
    return 'Age is required';
  }

  final ageRegExp = RegExp(r'^\d{1,3}$');

  if (!ageRegExp.hasMatch(value)) {
    return 'Invalid age format';
  }

  return null; // Valid
}

String? validateOtp(String? value) {
  if (value == null || value.isEmpty) {
    return 'OTP is required';
  }

  final otpRegExp = RegExp(r'^\d{4}$');

  if (!otpRegExp.hasMatch(value)) {
    return 'Invalid OTP format. Use 4 digits';
  }

  return null; // Valid
}

String maskEmail(String email) {
  final parts = email.split('@');
  if (parts.length != 2) return email;

  final username = parts[0];
  final domain = parts[1];

  final visible = username.length > 4
      ? username.substring(username.length - 4)
      : username;
  return '****$visible@$domain';
}

String? emptyStringValidator(String? value, String valueType) {
  if (value == null || value.isEmpty) {
    return "$valueType ${"can't be empty"}";
  } else {
    return null;
  }
}

String? validateSubject(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Subject field is required'.tr;
  }
  return null;
}

String? validateMessage(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Message field is required'.tr;
  }
  if (value.trim().length < 10) {
    return "Please enter at least 10 characters.";
  }
  return null;
}
