import 'package:flutter/material.dart';
import 'package:salon_user/appstyle/app_styles.dart';
import 'package:salon_user/dashboard/HomePage.dart';
import 'package:salon_user/widget/BackWidget.dart';
import 'package:salon_user/widget/button_widget.dart';

// ignore: camel_case_types
class changePassword extends StatefulWidget {
  const changePassword({Key? key}) : super(key: key);

  @override
  State<changePassword> createState() => _changePasswordState();
}

class _changePasswordState extends State<changePassword> {
  final _fromkey = GlobalKey<FormState>();
  TextEditingController oldPassword = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController conformpassword = TextEditingController();
  bool _isObscure = true;
  bool _isObscure1 = true;
  bool _isObscure2 = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Stack(
            children: [
              Container(
                color: const Color(0xFF454D7D),
                height: 150,
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height,
                width: MediaQuery.of(context).size.width,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    SizedBox(
                      height: 40,
                    ),
                    BackWidget(),
                  ],
                ),
              ),
              Container(
                height: MediaQuery.of(context).size.height,
                width: MediaQuery.of(context).size.width,
                transform: Matrix4.translationValues(0, 130, 1),
                decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    )),
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Column(
                    children: [
                      const SizedBox(
                        height: 15,
                      ),
                      const Text(
                        'Change Password',
                        style: TextStyle(
                            fontFamily: 'font1',
                            color: AppStyles.secondaryColor,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.bold,
                            fontSize: 25),
                      ),
                      const SizedBox(
                        height:25,
                      ),
                      _SingUp(context),
                      _button(context),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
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
              //  controller: CardType,
              // validator: (value) {
              //   if (value!.isEmpty) {
              //     return 'Please enter card name';
              //   }
              //   return null;
              // },
              decoration: InputDecoration(
                fillColor: AppStyles.transperblue.withOpacity(0.7),
                border: const OutlineInputBorder(),
                filled: true,
                prefixIcon: const Icon(Icons.lock),
                hintText: "Old Password",
                hintStyle: const TextStyle(
                    fontFamily: 'font1',
                    color: Colors.grey,
                    letterSpacing: 0.0,
                    fontSize: 15),
                // contentPadding: const EdgeInsets.symmetric(vertical: 20),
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
            height: 10,
          ),
          SizedBox(
            height: 70,
            child: TextFormField(
              controller: password,
              obscureText: !_isObscure,
              keyboardType: TextInputType.text,
              // validator: (value) {
              //   if (value!.isEmpty) {
              //     return "plz enter password";
              //   }
              //   return null;
              // },
              decoration: InputDecoration(
                fillColor: AppStyles.transperblue.withOpacity(0.7),
                border: const OutlineInputBorder(),
                filled: true,
                hintText: "New Password",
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
            height: 10,
          ),
          SizedBox(
            height: 70,
            child: TextFormField(
              controller: conformpassword,
              obscureText: !_isObscure1,
              keyboardType: TextInputType.text,
              // validator: (value) {
              //   if (value!.isEmpty) {
              //     return "plz re-enter password";
              //   }
              //   if (password.text != conformpassword.text) {
              //     return "Passwords does not match";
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
          const SizedBox(
            height: 30,
          ),
        ],
      ),
    );
  }

  Widget _button(BuildContext context) {
    return Column(
      children: [
        Button(
          title: 'Change Password',
          onClick: () {
            if (_fromkey.currentState!.validate()) {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => const MyHomePage()));
            }
          },
        )
      ],
    );
  }
}
