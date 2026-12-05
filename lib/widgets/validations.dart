import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

isNameValid(String value) {
  if (value.isEmpty) {
    return 'Enter your name';
  }
}

isEmailValid(String value) {
  if (value.isEmpty) {
    return 'Enter your email address';
  } else if (!GetUtils.isEmail(value)) {
    return 'Enter valid email address';
  }
}

isPhoneValid(String value) {
  if (value.isEmpty) {
    return 'Enter phone number';
  } /*else if (!GetUtils.isEmail(value)) {
    return 'Enter valid email address';
  }*/
}

isPasswordValid(String value) {
  if (value.isEmpty) {
    return 'Please enter password';
  }
  if (value.length < 6) {
    return 'Your password is too short';
  } else {
    return null;
  }
}

isConfirmPassword(String value, String password) {
  if (value.isEmpty) {
    return 'Enter password again';
  }
  else if (password.isEmpty) {
    return 'Plz enter password';
  } else if(value !=password){
    return "Your password don't match";
  }
}
