import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:google_fonts/google_fonts.dart';
import 'package:salon_user/appstyle/app_styles.dart';
import 'package:salon_user/dashboard/HomePage.dart';
import 'package:salon_user/widget/BackWidget.dart';
import 'package:salon_user/widget/button_widget.dart';

// ignore: camel_case_types
class otp extends StatefulWidget {
  const otp({Key? key}) : super(key: key);

  @override
  State<otp> createState() => _otpState();
}

// ignore: camel_case_types
class _otpState extends State<otp> {
  // bool _isLoading = false;
  // void _startLoading()async{
  //   setState(() {
  //     _isLoading = true;
  //   });
  // }
  bool isLoading = false;
  final fieldText = TextEditingController();
  void clearText() {
    fieldText.clear();
  }

  final _fromkey = GlobalKey<FormState>();
  TextEditingController otp1 = TextEditingController();
  TextEditingController otp2 = TextEditingController();
  TextEditingController otp3 = TextEditingController();
  TextEditingController otp4 = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppStyles.primaryMainColor,
      resizeToAvoidBottomInset: true,
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          children: [
            Stack(
              children: [
                Container(
                  color: AppStyles.primaryMainColor,
                  height: 150,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: const [
                      SizedBox(
                        height: 80,
                      ),
                      BackWidget(),
                    ],
                  ),
                ),
              ],
            ),
            Container(
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
              decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(40),
                    topRight: Radius.circular(40),
                  )),
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  children: [
                    const SizedBox(
                      height: 25,
                    ),
                    const Text(
                      'OTP Verification',
                      style: TextStyle(
                          fontFamily: 'font1',
                          color: AppStyles.secondaryColor,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.bold,
                          fontSize: 30),
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    Image.asset(
                      'assets/images/otp/otp.png',
                      height: 200,
                    ),
                    _otp(context),
                    SizedBox(
                      height: 20,
                    ),
                    Button(
                        title: 'Submit',
                        onClick: () {
                          if (_fromkey.currentState!.validate()) {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => MyHomePage()));
                          }
                          //# cleacr to textfild use in user goto next Page
                          // otp1.clear();
                          // otp2.clear();
                          // otp3.clear();
                          // otp4.clear();
                        })
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _otp(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const SizedBox(
          height: 30,
        ),
        Text(
          'Enter OTP',
          style: GoogleFonts.montserrat(
            textStyle: const TextStyle(
                color: Colors.grey, letterSpacing: 0.0, fontSize: 20),
          ),
        ),
        const SizedBox(
          height: 20,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Didn't get OTP code ? ",
              style: TextStyle(
                  color: AppStyles.grey, letterSpacing: 0.0, fontSize: 20),
            ),
            GestureDetector(
              onTap: () async {
                //await  Navigator.of(context).push(MaterialPageRoute(builder: (_)=>otp()));
                setState(() {
                  isLoading = true;
                });
                Future.delayed(Duration(seconds: 3), () {
                  setState(() {
                    isLoading = false;
                  });
                });
                otp1.clear();
                otp2.clear();
                otp3.clear();
                otp4.clear();
              },
              child: isLoading
                  ? CircularProgressIndicator(
                      color: AppStyles.secondaryColor,
                    )
                  : Text(
                      "RESEND",
                      style: TextStyle(
                          color: AppStyles.secondaryColor,
                          letterSpacing: 0.0,
                          fontSize: 20),
                    ),
            ),
          ],
        ),
        Form(
          key: _fromkey,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                height: 68,
                width: 64,
                child: TextFormField(
                  controller: otp1,
                  // validator: (value) {
                  //   if (value!.isEmpty) {
                  //     return "";
                  //   }
                  //   return null;
                  // },
                  onChanged: (value) {
                    if (value.length == 1) {
                      FocusScope.of(context).nextFocus();
                    }
                  },
                  style: Theme.of(context).textTheme.headlineMedium,
                  textAlign: TextAlign.center,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    LengthLimitingTextInputFormatter(1),
                    FilteringTextInputFormatter.digitsOnly,
                  ],
                ),
              ),
              SizedBox(
                height: 68,
                width: 64,
                child: TextFormField(
                  controller: otp2,
                  // validator: (value) {
                  //   if (value!.isEmpty) {
                  //     return "";
                  //   }
                  //   return null;
                  // },
                  onChanged: (value) {
                    if (value.length == 1) {
                      FocusScope.of(context).nextFocus();
                    }
                  },
                  style: Theme.of(context).textTheme.headlineMedium,
                  textAlign: TextAlign.center,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    LengthLimitingTextInputFormatter(1),
                    FilteringTextInputFormatter.digitsOnly,
                  ],
                ),
              ),
              SizedBox(
                height: 68,
                width: 64,
                child: TextFormField(
                  controller: otp3,
                  // validator: (value) {
                  //   if (value!.isEmpty) {
                  //     return "";
                  //   }
                  //   return null;
                  // },
                  onChanged: (value) {
                    if (value.length == 1) {
                      FocusScope.of(context).nextFocus();
                    }
                  },
                  style: Theme.of(context).textTheme.headlineLarge,
                  textAlign: TextAlign.center,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    LengthLimitingTextInputFormatter(1),
                    FilteringTextInputFormatter.digitsOnly,
                  ],
                ),
              ),
              SizedBox(
                height: 68,
                width: 64,
                child: TextFormField(
                  controller: otp4,
                  // validator: (value) {
                  //   if (value!.isEmpty) {
                  //     return "";
                  //   }
                  //   return null;
                  // },
                  onChanged: (value) {
                    if (value.length == 1) {
                      FocusScope.of(context).nextFocus();
                    }
                  },
                  style: Theme.of(context).textTheme.headlineMedium,
                  textAlign: TextAlign.center,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    LengthLimitingTextInputFormatter(1),
                    FilteringTextInputFormatter.digitsOnly,
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
