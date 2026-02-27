import 'package:flutter/material.dart';
import 'package:salon_user/appstyle/app_styles.dart';
import 'package:salon_user/service/service_conform.dart';
import 'package:salon_user/widget/BackWidget.dart';
import 'package:salon_user/widget/button_widget.dart';

class PaymentSuccess extends StatefulWidget {
  const PaymentSuccess({Key? key}) : super(key: key);

  @override
  State<PaymentSuccess> createState() => _PaymentSuccessState();
}

class _PaymentSuccessState extends State<PaymentSuccess> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppStyles.primaryMainColor,
      body: Column(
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
                  )),
              Container(
                height: MediaQuery.of(context).size.height,
                width: MediaQuery.of(context).size.width,
                transform: Matrix4.translationValues(0, 130, 1),
                decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(40),
                      topRight: Radius.circular(40),
                    )),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(
                      height: 20,
                    ),
                    _Stepper(context),
                    const SizedBox(
                      height: 20,
                    ),
                  ],
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _Stepper(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        children: [
          const Text(
            'Appointment',
            style: TextStyle(
                color: AppStyles.secondaryColor,
                fontWeight: FontWeight.bold,
                fontFamily: 'font1',
                letterSpacing: 0.5,
                fontSize: AppStyles.fullTextSize),
          ),
          const SizedBox(
            height: 20,
          ),
          Image.asset(
            'assets/images/step3.png',
            height: 70,
            fit: BoxFit.cover,
          ),
          const SizedBox(
            height: 60,
          ),
          Image.asset(
            'assets/images/check.png',
            height: 100,
            width: 100,
            fit: BoxFit.cover,
          ),
          const SizedBox(
            height: 20,
          ),
          const Text(
            "Appointment successful!",
            style: TextStyle(
                color: AppStyles.primaryMainColor,
                fontWeight: FontWeight.bold,
                fontFamily: 'font1',
                letterSpacing: 0.5,
                fontSize: AppStyles.largeTextSize),
          ),
          const SizedBox(height: 3,),
          const Text(
            'Thank you For Requesting',
            style: TextStyle(
                color: AppStyles.primaryMainColor,
                fontWeight: FontWeight.bold,
                fontFamily: 'font1',
                letterSpacing: 0.5,
                fontSize: AppStyles.largeTextSize),
          ),
          const SizedBox(height: 3,),
          const Text(
            'Your Appointment.',
            style: TextStyle(
                color: AppStyles.primaryMainColor,
                fontWeight: FontWeight.bold,
                fontFamily: 'font1',
                letterSpacing: 0.5,
                fontSize: AppStyles.largeTextSize),
          ),
          const SizedBox(
            height: 30,
          ),
          Button(
              title: 'Ok',
              onClick: () {
                Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => const Conform()));
              })
        ],
      ),
    );
  }
}
