import 'package:flutter/material.dart';
import 'package:salon_user/appstyle/app_styles.dart';
import 'package:salon_user/auth/otpScreen.dart';
import 'package:salon_user/widget/BackWidget.dart';
import 'package:salon_user/widget/button_widget.dart';
class ForgetPassword extends StatefulWidget {
  const ForgetPassword({Key? key}) : super(key: key);

  @override
  State<ForgetPassword> createState() => _ForgetPasswordState();
}

class _ForgetPasswordState extends State<ForgetPassword> {
  final _fromkey = GlobalKey<FormState>();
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
                    // color: AppStyles.primaryMainColor,
                    height: 150,
                  ),
                  SizedBox(
                    width: MediaQuery.of(context).size.width,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        SizedBox(height: 70,),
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
                      topRight:Radius.circular(40) ,
                    )
                ),
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Column(
                    children: [
                      const SizedBox(height: 15,),
                      const Text('Forgot Password',
                        style: TextStyle(
                            fontFamily: 'font1',
                            color:AppStyles.secondaryColor,
                            fontWeight: FontWeight.bold,
                            fontSize: AppStyles.fullTextSize),
                      ),
                      const SizedBox(height: 30,),
                      Form(
                        key: _fromkey,
                        child: SizedBox(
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
                              fillColor:AppStyles.transperblue.withOpacity(0.7),
                              border: const OutlineInputBorder(),
                              filled: true,
                              hintText: "Email Address",
                              hintStyle:  const TextStyle(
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
                            autofocus: true,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20,),
                      Button(
                        title: 'Send Code',
                        onClick: () {
                          if (_fromkey.currentState!.validate()){
                            Navigator.push(context,
                                MaterialPageRoute(builder: (context) => const otp()));
                          }
                        },
                      )
                    ],
                  ),
                ),
              ),
            ],
          )
      ),
    );
  }
}
