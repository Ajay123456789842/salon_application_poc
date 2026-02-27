import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:salon_user/appstyle/app_styles.dart';
import 'package:salon_user/auth/SingIn.dart';
import 'package:salon_user/auth/singup.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({Key? key}) : super(key: key);

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
              child: Stack(
                children: [
                  Positioned(
                    child: Image.asset(
                      'assets/images/intro/1.png',
                      height: MediaQuery.of(context).size.height,
                      width: MediaQuery.of(context).size.width,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(0.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        _text(context),
                        //_introButton(context)
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // _Image(context),
            // _introButton(context),
          ],
        ),
      ),
    );
  }

  Widget _text(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      color: AppStyles.black.withOpacity(0.5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Welcome to Smart Salon',
            style: TextStyle(
                fontFamily: 'font1',
                color: AppStyles.white,
                letterSpacing: 0.0,
                fontWeight: FontWeight.bold,
                fontSize: 30),
          ),
         /* Text(
            'Smart Salon',
            style: TextStyle(
                fontFamily: 'font1',
                color: AppStyles.white,
                letterSpacing: 0.0,
                fontWeight: FontWeight.bold,
                fontSize: 30),
          ),*/
          const SizedBox(
            height: 10,
          ),
          const Text(
            'Be your own kine of beautiful and create new look',
            style: TextStyle(
                fontFamily: 'font1',
                color: AppStyles.white,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.0,
                fontSize: 18),
          ),
          Column(
            children: [
              const SizedBox(
                height: 13,
              ),
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: Row(
                  children: [
                    SizedBox(
                      height: 40,
                      width: 150,
                      child: TextButton(
                        onPressed: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => const Singin()));
                        },
                        style: ButtonStyle(
                            backgroundColor: MaterialStateProperty.all(
                                AppStyles.secondaryColor),
                            shape: MaterialStateProperty.all(
                              RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20.0)),
                            )),
                        child: Text(
                          'Sign In',
                          style: GoogleFonts.inter(
                            textStyle: const TextStyle(
                                color: AppStyles.white,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 0.0,
                                fontSize: 18),
                          ),
                        ),
                      ),
                    ),
                    const Spacer(),
                    SizedBox(
                      height: 40,
                      width: 150,
                      child: TextButton(
                        onPressed: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => const Singup()));
                        },
                        style: ButtonStyle(
                            backgroundColor:
                                MaterialStateProperty.all(AppStyles.white),
                            shape: MaterialStateProperty.all(
                              RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30.0)),
                            )),
                        child: Text(
                          'Sign up',
                          style: GoogleFonts.inter(
                            textStyle: const TextStyle(
                                color: AppStyles.black,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 0.0,
                                fontSize: 18),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
  // Widget _introButton(BuildContext context){
  //   return
  // }
}
