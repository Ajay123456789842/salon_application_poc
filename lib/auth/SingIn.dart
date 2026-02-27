import 'package:flutter/material.dart';
import 'package:salon_user/appstyle/app_styles.dart';
import 'package:salon_user/auth/forget_password.dart';
import 'package:salon_user/auth/singup.dart';
import 'package:salon_user/dashboard/HomePage.dart';
import 'package:salon_user/widget/BackWidget.dart';
import 'package:salon_user/widget/button_widget.dart';

class Singin extends StatefulWidget {
  const Singin({Key? key}) : super(key: key);

  @override
  State<Singin> createState() => _SinginState();
}

class _SinginState extends State<Singin> {
  final _fromkey = GlobalKey<FormState>();
  bool _isObscure = true;
  bool checkboxvalue = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppStyles.primaryMainColor,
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
                        height: 20,
                      ),
                      const Text(
                        'Sign In',
                        style: TextStyle(
                            fontFamily: 'font1',
                            color: AppStyles.secondaryColor,
                            fontWeight: FontWeight.bold,
                            fontSize: AppStyles.fullTextSize),
                      ),
                      const SizedBox(
                        height: 30,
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
            height: 5,
          ),
          SizedBox(
            height: 70,
            width: MediaQuery.of(context).size.width,
            child: TextFormField(
              // validator: (value) {
              //   if (value!.isEmpty) {
              //     return 'Please enter email adress';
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
                hintText: "Email Address",
                hintStyle: const TextStyle(
                    fontFamily: 'font1',
                    color: Colors.grey,
                    letterSpacing: 0.0,
                    fontSize: 15),
                prefixIcon: const Icon(Icons.email),
                contentPadding: const EdgeInsets.symmetric(vertical: 20),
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
              obscureText: !_isObscure,
              keyboardType: TextInputType.text,
              // validator: (value) {
              //   if (value!.isEmpty) {
              //     return "Please enter password";
              //   }
              //   return null;
              // },
              decoration: InputDecoration(
                fillColor: AppStyles.transperblue.withOpacity(0.800),
                border: const OutlineInputBorder(),
                filled: true,
                hintText: "Password",
                hintStyle: const TextStyle(
                    color: Colors.grey,
                    fontFamily: 'font1',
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
          Row(
            children: [
              const SizedBox(
                height: 30,
              ),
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
                "Remember me",
                style: TextStyle(
                  fontFamily: 'font1',
                  color: AppStyles.primaryMainColor,
                  fontSize: AppStyles.extraSmallTextSize,
                  letterSpacing: 0.0,
                ),
              ),
              const Spacer(),
              TextButton(
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(
                      builder: (context) => const ForgetPassword()));
                },
                child: const Text(
                  "Forgot Password ?",
                  style: TextStyle(
                    fontFamily: 'font1',
                    color: AppStyles.primaryMainColor,
                    fontSize: AppStyles.extraSmallTextSize,
                    letterSpacing: 0.0,
                  ),
                ),
              )
            ],
          ),
        ],
      ),
    );
  }

  Widget _button(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 35),
        Align(
            alignment: Alignment.center,
            // ignore: deprecated_member_use
            child: Button(
              onClick: () {
                if (_fromkey.currentState!.validate()) {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => const MyHomePage()));
                }
              },
              title: 'Sign In Account',
            )),
        const SizedBox(
          height: 30,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "If you have no an account? ",
              style: TextStyle(
                  fontFamily: 'font1',
                  color: AppStyles.primaryMainColor,
                  fontWeight: FontWeight.bold,
                  fontSize: AppStyles.extraSmallTextSize,
                  letterSpacing: 0.0),
            ),
            InkWell(
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => const Singup()));
              },
              child: const Text(
                "Sign up",
                style: TextStyle(
                    fontFamily: 'font1',
                    color: AppStyles.secondaryColor,
                    fontWeight: FontWeight.bold,
                    fontSize: AppStyles.extraSmallTextSize,
                    letterSpacing: 0.0),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
