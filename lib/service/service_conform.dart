import 'package:flutter/material.dart';
import 'package:salon_user/appstyle/app_styles.dart';
import 'package:salon_user/payment/paymentWidget/amount_container_widget.dart';
import 'package:salon_user/payment/paymentWidget/amount_detail_widget.dart';
import 'package:salon_user/payment/paymentWidget/service_conform_date_widget.dart';
import 'package:salon_user/payment/paymentWidget/service_profile_widget.dart';
import 'package:salon_user/service/service_thanks.dart';
import 'package:salon_user/widget/BackWidget.dart';
import 'package:salon_user/widget/button_widget.dart';

class Conform extends StatefulWidget {
  const Conform({Key? key}) : super(key: key);
  @override
  State<Conform> createState() => _ConformState();
}

class _ConformState extends State<Conform> {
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
                    )),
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(
                    height: 30,
                  ),
                  const Text(
                    'Hi! We Confirm your Request!',
                    style: TextStyle(
                        color: AppStyles.secondaryColor,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'font1',
                        letterSpacing: 0.5,
                        fontSize: 20),
                  ),
                  const ProfileImage(),
                  const ServiceDate(),
                  const SizedBox(height: 10,),
                  const AmountContainer(),
                  const SizedBox(height: 10,),
                  const AmountDetail(),
                  _finishbutton(context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _finishbutton(BuildContext context) {
    return Column(
      children: [
        const SizedBox(
          height: 15,
        ),
        Button(
            title: 'Finish',
            onClick: () {
              Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const servicethanks()));
            }),
        const SizedBox(
          height: 20,
        ),
      ],
    );
  }
}
