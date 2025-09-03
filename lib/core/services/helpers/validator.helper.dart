// ignore_for_file: public_member_api_docs

///
/// [ValidatorHelper]
///
class ValidatorHelper {
  static final RegExp _emailRegex = RegExp(
    r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9-]+\.[a-zA-Z]+",
  );
  static final RegExp _passwordRegex = RegExp(
    r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])',
  );

  ///
  /// Validate email
  ///
  static ValidatorState validateEmail(String? field) {
    bool isValid = true;
    String? message;

    if (field == null) {
      isValid = false;
      message = 'Email should not be blank';
    }

    if (field!.isEmpty) {
      isValid = false;
      message = 'Email should not be blank';
    } else if (!_emailRegex.hasMatch(field)) {
      isValid = false;
      message = 'Please enter a valid Email address';
    }

    return ValidatorState(isValid: isValid, message: message);
  }

  ///
  /// Validate password
  ///
  static ValidatorState validatePassword(
    String? password, {
    int? minLength = 8,
    bool validateFormat = false,
  }) {
    bool isValid = true;
    String? message;

    if (password == null) {
      isValid = false;
      message = 'Password should not be blank';
    }

    if (minLength != null && password!.length < minLength) {
      isValid = false;
      message = 'Password length should be 8 letters';
    }

    if (password!.isEmpty) {
      isValid = false;
      message = 'Password should not be blank';
    } else if (validateFormat && !_passwordRegex.hasMatch(password)) {
      isValid = false;
      message =
          'Your password must be composed of at least 8 characters with at least one number, one uppercase, one lowercase"';
    }

    return ValidatorState(isValid: isValid, message: message);
  }

  ///
  /// Validate field required
  ///
  static ValidatorState validateRequired(dynamic value) {
    bool isValid = true;
    String? message;

    if (value == null || (value is String && value.isEmpty)) {
      isValid = false;
      message = 'This field is required';
    }

    return ValidatorState(isValid: isValid, message: message);
  }

  ///
  /// Validate father name
  ///
  static ValidatorState validateCommonFiled(dynamic value) {
    bool isValid = true;
    String? message;

    if (value == null || (value is String && value.isEmpty)) {
      isValid = false;
      message = 'Please fill the required field';
    }

    return ValidatorState(isValid: isValid, message: message);
  }

  ///
  /// Validate field required
  ///
  static ValidatorState validatePhoneNumber(String? phoneController) {
    bool isValid = true;
    String? message;

    if (phoneController == null) {
      isValid = false;
      message = "Mobile number should not be blank";
    } else if (phoneController.isEmpty) {
      isValid = false;
      message = "Mobile number should not be blank";
    }

    return ValidatorState(isValid: isValid, message: message);
  }
}

///
/// [ValidatorState]
///
class ValidatorState {
  ///
  /// isValid
  ///
  final bool isValid;

  ///
  /// Error message
  ///
  final String? message;

  ///
  /// Constructor
  ///
  ValidatorState({required this.isValid, this.message});

  ///
  /// isNotValid
  ///
  bool get isNotValid => !isValid;
}
