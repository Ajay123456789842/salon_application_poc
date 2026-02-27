import 'package:flutter/material.dart';
import 'package:salon_user/appstyle/app_styles.dart';
import 'package:salon_user/payment/payment.dart';
import 'package:salon_user/widget/BackWidget.dart';
import 'package:salon_user/widget/button_widget.dart';

// ignore: camel_case_types
class userinvoice extends StatefulWidget {
  const userinvoice({Key? key}) : super(key: key);

  @override
  State<userinvoice> createState() => _userinvoiceState();
}

// ignore: camel_case_types
class _userinvoiceState extends State<userinvoice> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppStyles.primaryMainColor,
      body: SingleChildScrollView(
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
                child: SingleChildScrollView(
                 physics: const NeverScrollableScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      _Apoinment(context),
                      const SizedBox(
                        height: 30,
                      ),

                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _Apoinment(BuildContext context) {
    return Column(
      children: [
        const Text(
          "Appointment",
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
          'assets/images/stap/step2.png',
          height: 70,
          fit: BoxFit.cover,
        ),
        const SizedBox(
          height: 30,
        ),
        const Text(
          "User Invoice",
          style: TextStyle(
              color: AppStyles.secondaryColor,
              fontWeight: FontWeight.bold,
              fontFamily: 'font1',
              letterSpacing: 0.5,
              fontSize: AppStyles.fullTextSize),
        ),
        const SizedBox(
          height: 30,
        ),
        Image.asset(
          'assets/images/qrcode.png',
          height: 150,
          width: 190,
          fit: BoxFit.fill,
        ),
        const SizedBox(
          height: 30,
        ),
        Column(
          children: [
            Row(
              children: const [
                Text(
                  'Name :  ',
                  style: TextStyle(
                      color: AppStyles.grey,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'font1'),
                ),
                SizedBox(
                  width: 5,
                ),
                Text(
                  'Isabelle Wilson',
                  style: TextStyle(
                      color: AppStyles.primaryMainColor,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'font1'),
                ),
                SizedBox(
                  width: 25,
                ),
                Text(
                  'Customer Id :',
                  style: TextStyle(
                      color: AppStyles.grey,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'font1'),
                ),
                SizedBox(
                  width: 15,
                ),
                Text(
                  '786K',
                  style: TextStyle(
                      color: AppStyles.primaryMainColor,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'font1'),
                ),
              ],
            ),
            const SizedBox(
              height: 10,
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Phone :',
                  style: TextStyle(
                      color: AppStyles.grey,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'font1'),
                ),
                SizedBox(
                  width: 8,
                ),
                Text(
                  '9781-123-570',
                  style: TextStyle(
                      color: AppStyles.primaryMainColor,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'font1'),
                ),
                SizedBox(
                  width: 30,
                ),
                Text(
                  'Salon Expert :',
                  style: TextStyle(
                      color: AppStyles.grey,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'font1'),
                ),
                SizedBox(
                  width: 12,
                ),
                Flexible(
                  child: Text(
                    'Washin Tomas',
                    style: TextStyle(
                        color: AppStyles.primaryMainColor,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'font1'),
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 10,
            ),
            Row(
              children: const [
                Text(
                  'Date : ',
                  style: TextStyle(
                      color: AppStyles.grey,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'font1'),
                ),
                SizedBox(
                  width: 12,
                ),
                Text(
                  '22 June, 2022',
                  style: TextStyle(
                      color: AppStyles.primaryMainColor,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'font1'),
                ),
                SizedBox(
                  width: 32,
                ),
                Text(
                  'Time : ',
                  style: TextStyle(
                      color: AppStyles.grey,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'font1'),
                ),
                SizedBox(
                  width: 55,
                ),
                Text(
                  '3:00 pm',
                  style: TextStyle(
                      color: AppStyles.primaryMainColor,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'font1'),
                ),
              ],
            ),
            const SizedBox(
              height: 10,
            ),
            Row(
              children: const [
                Text(
                  'Discount : ',
                  style: TextStyle(
                      color: AppStyles.grey,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'font1'),
                ),
                SizedBox(
                  width: 5,
                ),
                Text(
                  '\$15 off',
                  style: TextStyle(
                      color: AppStyles.primaryMainColor,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'font1'),
                ),
                SizedBox(
                  width: 57,
                ),
                Text(
                  'Amount : ',
                  style: TextStyle(
                      color: AppStyles.grey,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'font1'),
                ),
                SizedBox(
                  width: 40,
                ),
                Text(
                  '\$250',
                  style: TextStyle(
                      color: AppStyles.primaryMainColor,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'font1'),
                ),
              ],
            ),
            const SizedBox(height: 30,),
            _gotoPayment(context),
          ],
        ),
      ],
    );
  }

  Widget _gotoPayment(BuildContext context) {
    return Column(
      children: [
        Button(
            title: 'Go to Payment',
            onClick: () {
              Navigator.of(context)
                  .push(MaterialPageRoute(builder: (_) => const Payment()));
            })
      ],
    );
  }
}
