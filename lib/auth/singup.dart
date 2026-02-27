import 'package:flutter/material.dart';
import 'package:salon_user/appstyle/app_styles.dart';
import 'package:salon_user/auth/SingIn.dart';
import 'package:salon_user/auth/otpScreen.dart';
import 'package:salon_user/auth/term%20and%20condition.dart';
import 'package:salon_user/widget/BackWidget.dart';
import 'package:salon_user/widget/button_widget.dart';

class Singup extends StatefulWidget {
  const Singup({Key? key}) : super(key: key);
  @override
  State<Singup> createState() => _SingupState();
}

class _SingupState extends State<Singup> {
  final _fromkey = GlobalKey<FormState>();
  // ignore: non_constant_identifier_names
  TextEditingController Email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController conformpassword = TextEditingController();
  bool _isObscure = true;
  bool _isObscure1 = true;
  bool checkboxvalue = false;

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
                    // color: AppStyles.primaryMainColor,
                    height: 150,
                  ),
                  SizedBox(
                    width: MediaQuery.of(context).size.width,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        SizedBox(
                          height: 70,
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
                        height: 15,
                      ),
                      const Text(
                        'Sign Up',
                        style: TextStyle(
                            fontFamily: 'font1',
                            color: AppStyles.secondaryColor,
                            fontWeight: FontWeight.bold,
                            fontSize: AppStyles.fullTextSize),
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      _SingUp(context),
                      _button(context),
                    ],
                  ),
                ),
              ),
            ],
          )),
    );
  }

  @override
  Widget _SingUp(BuildContext context) {
    return Form(
      key: _fromkey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(
            height: 40,
          ),
          SizedBox(
            height: 70,
            child: TextFormField(
              // validator: (value) {
              //   if (value!.isEmpty) {
              //     return 'Please enter email address or password';
              //   }
              //   // if (!RegExp("^[a-zA-Z0-9+_.-]+@[a-zA-Z0-9.-]+.[a-z]")
              //   //     .hasMatch(value)) {
              //   //   return 'Please a valid Email';
              //   // }
              //   return null;
              // },
              decoration: InputDecoration(
                fillColor: AppStyles.transperblue.withOpacity(0.7),
                border: const OutlineInputBorder(),
                filled: true,
                hintText: "Email Address ",
                hintStyle: const TextStyle(
                    color: Colors.grey,
                    letterSpacing: 0.0,
                    fontFamily: 'font1',
                    fontSize: 15),
                prefixIcon: const Icon(Icons.email),
                contentPadding: const EdgeInsets.all(20),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30.0),
                  borderSide: BorderSide(
                    color: AppStyles.transperblue.withOpacity(0.7),
                    width: 0.0,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30.0),
                  borderSide: BorderSide(
                      color: AppStyles.transperblue.withOpacity(0.7),
                      width: 0.0),
                ),
              ),
              autofocus: false,
            ),
          ),
          const SizedBox(
            height: 5,
          ),
          SizedBox(
            height: 70,
            child: TextFormField(
              controller: password,
              obscureText: !_isObscure,
              keyboardType: TextInputType.text,
              // validator: (value) {
              //   if (value!.isEmpty) {
              //     return "Please enter password";
              //   }
              //   return null;
              // },
              decoration: InputDecoration(
                fillColor: AppStyles.transperblue.withOpacity(0.7),
                border: const OutlineInputBorder(),
                filled: true,
                hintText: "Password",
                hintStyle: const TextStyle(
                    fontFamily: 'font1',
                    color: Colors.grey,
                    letterSpacing: 0.0),
                prefixIcon: const Icon(
                  Icons.lock,
                ),
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(
                      () {
                        _isObscure = !_isObscure;
                      },
                    );
                  },
                  icon: Icon(
                    _isObscure ? Icons.visibility : Icons.visibility_off,
                    color: Colors.black,
                  ),
                ),
                contentPadding: const EdgeInsets.all(20),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30.0),
                  borderSide: BorderSide(
                    color: AppStyles.transperblue.withOpacity(0.7),
                    width: 0.0,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30.0),
                  borderSide: BorderSide(
                      color: AppStyles.transperblue.withOpacity(0.7),
                      width: 0.0),
                ),
              ),
            ),
          ),
          const SizedBox(
            height: 5,
          ),
          SizedBox(
            height: 70,
            child: TextFormField(
              controller: conformpassword,
              obscureText: !_isObscure1,
              keyboardType: TextInputType.text,
              // validator: (value) {
              //   if (value!.isEmpty) {
              //     return "Please re-enter password";
              //   }
              //   if (password.text != conformpassword.text) {
              //     return "Paasword does not match";
              //   }
              //   return null;
              // },
              decoration: InputDecoration(
                fillColor: AppStyles.transperblue.withOpacity(0.7),
                border: const OutlineInputBorder(),
                filled: true,
                hintText: "Confirm Password",
                hintStyle: const TextStyle(
                    color: Colors.grey,
                    fontFamily: 'font1',
                    letterSpacing: 0.0),
                prefixIcon: const Icon(
                  Icons.lock,
                ),
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      _isObscure1 = !_isObscure1;
                    });
                  },
                  icon: Icon(
                    _isObscure1 ? Icons.visibility : Icons.visibility_off,
                    color: Colors.black,
                  ),
                ),
                contentPadding: const EdgeInsets.all(20),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30.0),
                  borderSide: BorderSide(
                    color: AppStyles.transperblue.withOpacity(0.7),
                    width: 0.0,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30.0),
                  borderSide: BorderSide(
                      color: AppStyles.transperblue.withOpacity(0.7),
                      width: 0.0),
                ),
              ),
            ),
          ),
          // const SizedBox(
          //   height:10,
          // ),
          Row(
            children: [
              Checkbox(
                checkColor: Colors.white,
                activeColor: Colors.blue,
                value: checkboxvalue,
                onChanged: (bool? value) {
                  setState(() {
                    checkboxvalue = value!;
                  });
                },
              ),
              const Text(
                'I accept the',
                style: TextStyle(
                  fontFamily: 'font1',
                  color: AppStyles.primaryMainColor,
                  fontSize: AppStyles.extraSmallTextSize,
                  letterSpacing: 0.0,
                ),
              ),
              InkWell(
                onTap: () {
                  Navigator.of(context).push(MaterialPageRoute(
                      builder: (context) => const TermAndCondition()));
                },
                child: const Text(
                  ' policy and privacy ',
                  style: TextStyle(
                      fontFamily: 'font1',
                      color: AppStyles.secondaryColor,
                      fontSize: AppStyles.extraSmallTextSize,
                      letterSpacing: 0.0),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _button(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 30),
        Align(
            alignment: Alignment.center,
            // ignore: deprecated_member_use
            child: Button(
              title: 'Create Account',
              onClick: () {
                if (_fromkey.currentState!.validate()) {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => const otp()));
                }
              },
            )),
        const SizedBox(
          height: 40,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Already have an account ? ",
              style: TextStyle(
                  color: AppStyles.primaryMainColor,
                  fontWeight: FontWeight.bold,
                  fontSize: AppStyles.extraSmallTextSize,
                  fontFamily: 'font1',
                  letterSpacing: 0.0),
            ),
            GestureDetector(
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => const Singin()));
              },
              child: const Text(
                'Sign In',
                style: TextStyle(
                    color: AppStyles.secondaryColor,
                    fontWeight: FontWeight.bold,
                    fontSize: AppStyles.extraSmallTextSize,
                    fontFamily: 'font1',
                    letterSpacing: 0.0),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
