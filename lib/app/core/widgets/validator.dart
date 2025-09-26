import 'package:platform20/export.dart';

class Validator {
  static String? fieldChecker(String value, String message) {
    if (value.isEmpty || value == "") {
      return "$message ${keyCannotEmpty.tr}";
    }
    // else if (value != value.trim()) {
    //   return keyRemoveExtraSpaces.tr;
    // }
    else {
      return null;
    }
  }

  static String? timeChecker(String value, String message) {
    if (value.isEmpty || value == "" || value.trim().isEmpty) {
      return "$message ${keyCannotEmpty.tr}";
    } else if (value[0] == "0") {
      return "Enter valid time in hours";
    } else {
      return null;
    }
  }

  static String? time(String value1, String value2) {
    if (value1.trim().isEmpty && value2.trim().isEmpty) {
      return null;
    } else if (value1.trim().isEmpty || value2.trim().isEmpty) {
      return "Select both time";
    } else if (checkGreaterTime(value1, value2) == false) {
      return "Start time should be less than end time";
    } else {
      return null;
    }
  }

  static String? time2(String value1, String value2) {
    if (value1.trim().isEmpty && value2.trim().isEmpty) {
      return null;
    } else if (value1.trim().isEmpty || value2.trim().isEmpty) {
      return "Select both time";
    } else if (checkGreaterTime(value1, value2) == false) {
      return "End time should be greater than start time";
    } else {
      return null;
    }
  }

  static String? priceChecker(String value, String message,String currencySelected) {

    if (value.isEmpty || value == "" || value.trim().isEmpty) {
      return "$message ${keyCannotEmpty.tr}";
    } else if (value[0] == "0") {
      return "Enter valid price";
    } else {
      return null;
    }
  }

  static String? validateLocation(String value, String message) {
    var pattern = r"^[^\s].+[^\s]$";
    RegExp regex = new RegExp(pattern);
    if (value.isEmpty || value == "") {
      return "$message ${keyCannotEmpty.tr}";
    } else if (value.toString().length < 3) {
      return keyMinimumRequirementThree.tr;
    }
    // else if (!regex.hasMatch(value)) {
    //   return keyRemoveExtraSpaces.tr;
    // }
    else {
      return null;
    }
  }

  static String? validateBusiness(String value, String message) {
    var pattern = r"^[^\s].+[^\s]$";
    RegExp regex = new RegExp(pattern);
    if (value.isEmpty || value == "") {
      return "$message ${keyCannotEmpty.tr}";
    } else if (value.toString().length < 3) {
      return keyMinimumRequirementThree.tr;
    }
    // else if (!regex.hasMatch(value)) {
    //   return keyRemoveExtraSpaces.tr;
    // }
    else {
      return null;
    }
  }

  static String? strongPasswordChecker(String value, String message) {
    if (value.isEmpty || value == "") {
      return "$message ${keyCannotEmpty.tr}";
    }
    // Check for at least one uppercase letter
    if (!RegExp(r'[A-Z]').hasMatch(value)) {
      return "Password must contain at least one uppercase letter";
    }

    // Check for at least one lowercase letter
    if (!RegExp(r'[a-z]').hasMatch(value)) {
      return "Password must contain at least one lowercase letter";
    }

    // Check for at least one digit
    if (!RegExp(r'[0-9]').hasMatch(value)) {
      return "Password must contain at least one number";
    }

    // Check for at least one special character
    if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(value)) {
      return "Password must contain at least one special character";
    }

    return null; // Return null if all conditions are met
  }

  static String? validateWebsite(String value, String message) {
    if (value.isEmpty) {
      return null;
    }

    var pattern =
        r"((https?:www\.)|(https?:\/\/))[-a-zA-Z0-9@:%._\+~#=]{1,256}\.[a-zA-Z0-9]{1,6}(\/[-a-zA-Z0-9()@:%_\+.~#?&\/=]*)?";
    RegExp regex = RegExp(pattern);

    if (!regex.hasMatch(value)) {
      return keyEnterValidUrl.tr;
    }
    return null;
  }
}

class UpperCaseTextFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    return TextEditingValue(
      text: newValue.text.toUpperCase(),
      selection: newValue.selection,
    );
  }
}
