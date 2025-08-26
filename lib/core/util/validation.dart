class ValidationForm {
  static String? userNameValidator(String? value) {
    if (value?.isEmpty ?? true) {
      return 'Please enter your name';
    } else if (value!.length < 6) {
      return 'Username must be at least 6 characters, numbers, or symbols';
    }
    return null;
  }

  static String? phone(String? phone) {
    if (phone == null || phone.isEmpty) {
      return 'Please enter your phone number';
    }

    final phoneRegex = RegExp(r'^(010|011|012|015)[0-9]{8}$');
    if (!phoneRegex.hasMatch(phone)) {
      return 'Invalid Egyptian phone number';
    }

    return null;
  }

  static String? email(String? email) {
    if (email == null || email.isEmpty) {
      return 'Please enter your email';
    }

    // Regular expression to validate email
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(email)) {
      return 'Invalid email address';
    }

    return null;
  }

  static String? password({
    required String? password,
    String? confirmPassword,
  }) {
    if (password?.isEmpty ?? true) {
      return 'Please enter your password';
    } else if (password!.length < 6) {
      return 'Password must be at least 6 characters, numbers, or symbols';
    } else if (password != confirmPassword && confirmPassword != null) {
      return 'Passwords do not match';
    } else {
      return null;
    }
  }
}
