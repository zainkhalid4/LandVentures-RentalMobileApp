import 'package:flutter_phone_direct_caller/flutter_phone_direct_caller.dart';

callNumber() async {
  const number = '03345019502'; //set the number here
  bool? res = await FlutterPhoneDirectCaller.callNumber(number);
}
