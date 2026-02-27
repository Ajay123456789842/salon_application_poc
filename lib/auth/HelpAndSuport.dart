import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:salon_user/appstyle/app_styles.dart';
import 'package:salon_user/widget/BackWidget.dart';

class HelpAndSoport extends StatefulWidget {
  const HelpAndSoport({Key? key}) : super(key: key);

  @override
  State<HelpAndSoport> createState() => _HelpAndSoportState();
}

class _HelpAndSoportState extends State<HelpAndSoport> {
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
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(
                        height: 15,
                      ),
                      const Center(
                        child: Text(
                          'Help & Support',
                          style: TextStyle(
                              fontFamily: 'font1',
                              color: AppStyles.secondaryColor,
                              fontWeight: FontWeight.bold,
                              fontSize: AppStyles.fullTextSize),
                        ),
                      ),
                      const SizedBox(
                        height: 30,
                      ),
                      _helpcontaim(context)
                    ],
                  ),
                ),
              ),
            ],
          )),
    );
  }

  Widget _helpcontaim(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("How we can help you ?",
              style: TextStyle(
                  fontFamily: 'font1',
                  color: AppStyles.black.withOpacity(0.7),
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.0,
                  fontSize: 15)),
          const SizedBox(
            height: 5,
          ),
          Text(
              "You Smart Salon and Smart Experts are always ready to help and support ! ",
              style: TextStyle(
                  fontFamily: 'font1',
                  color: AppStyles.black.withOpacity(0.7),
                  letterSpacing: 0.0,
                  fontSize: 15)),
          const SizedBox(height: 15,),
          Text("How this app help me ?",
              style: TextStyle(
                  fontFamily: 'font1',
                  color: AppStyles.black.withOpacity(0.7),
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.0,
                  fontSize: 15)),
          const SizedBox(
            height: 5,
          ),
          Text(
              "We Develop this app for better service & support to customers , now you do not require to wait for your turns. you can prebook your order via app and get your favorite experts slot book for you ! ",
              style: TextStyle(
                  fontFamily: 'font1',
                  color: AppStyles.black.withOpacity(0.7),
                  letterSpacing: 0.0,
                  fontSize: 15)),
          const SizedBox(height: 15,),
          Text("Can i pay online ?  ",
              style: TextStyle(
                  fontFamily: 'font1',
                  color: AppStyles.black.withOpacity(0.7),
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.0,
                  fontSize: 15)),
          const SizedBox(
            height: 5,
          ),
          Text(
              "Yes you we have different payment methods available on application , after completion service or before service you can pay online via app ?",
              style: TextStyle(
                  fontFamily: 'font1',
                  color: AppStyles.black.withOpacity(0.7),
                  letterSpacing: 0.0,
                  fontSize: 15)),
          const SizedBox(height: 15,),
          Text("Can I Purchase Hair Color Product and get delivery at my home ? ",
              style: TextStyle(
                  fontFamily: 'font1',
                  color: AppStyles.black.withOpacity(0.7),
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.0,
                  fontSize: 15)),
          const SizedBox(
            height: 5,
          ),
          Text(
              "Yes ! now customer can order from our products section , we have launch new products based on customer feedback and need in best price , Now you can order and get delivery at your home !",
              style: TextStyle(
                  fontFamily: 'font1',
                  color: AppStyles.black.withOpacity(0.7),
                  letterSpacing: 0.0,
                  fontSize: 15)),
        ],
      ),
    );
  }
}
