import 'package:flutter/material.dart';
import '../../appstyle/app_styles.dart';
class ServiceDate extends StatefulWidget {
  const ServiceDate({Key? key}) : super(key: key);

  @override
  State<ServiceDate> createState() => _ServiceDateState();
}

class _ServiceDateState extends State<ServiceDate> {
  @override
  Widget build(BuildContext context) {
      return Padding(
        padding: const EdgeInsets.only(left: 15.0,right: 15.0),
        child: Column(
          children: [
            const Align(
              alignment: Alignment.topLeft,
              child: Text(
                "Date & Time",
                style:  TextStyle(
                    color:AppStyles.primaryMainColor,
                    letterSpacing: 0.0,
                    fontFamily: 'font1',
                    fontWeight: FontWeight.bold,
                    fontSize: 20),
              ),
            ),
            const SizedBox(height: 10,),
            Row(
              children: const [
                Text(
                  'Date :',
                  style:  TextStyle(
                      color: AppStyles.grey,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.0,
                      fontFamily: 'font1',
                      fontSize: 15),
                ),
                Spacer(),
                Text(
                  '25 August 2022',
                  style:  TextStyle(
                      color: AppStyles.primaryMainColor,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'font1',
                      letterSpacing: 0.0,
                      fontSize: 15),
                ),
              ],
            ),
            const SizedBox(height: 10,),
            Row(
              children: const [
                Text(
                  'Time :',
                  style:  TextStyle(
                      color: AppStyles.grey,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.0,
                      fontFamily: 'font1',
                      fontSize: 15),
                ),
                Spacer(),
                Text(
                  '08:00 PM           ',
                  style:  TextStyle(
                      color: AppStyles.primaryMainColor,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'font1',
                      letterSpacing: 0.0,
                      fontSize: 15),
                ),
              ],
            ),
            const SizedBox(height: 10,),
            const Align(
              alignment: Alignment.topLeft,
              child: Text(
                'Amount',
                style:  TextStyle(
                    fontFamily: 'font1',
                    color:AppStyles.primaryMainColor,
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.bold,
                    fontSize: 20),
              ),
            ),
          ],
        ),
      );
  }
}
