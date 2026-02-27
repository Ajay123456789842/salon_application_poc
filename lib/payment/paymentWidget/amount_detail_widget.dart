import 'package:flutter/material.dart';
import 'package:salon_user/appstyle/app_styles.dart';
class AmountDetail extends StatefulWidget {
  const AmountDetail({Key? key}) : super(key: key);

  @override
  State<AmountDetail> createState() => _AmountDetailState();
}

class _AmountDetailState extends State<AmountDetail> {
  @override
  Widget build(BuildContext context) {
      return Padding(
        padding: const EdgeInsets.only(left: 15.0,right: 15.0),
        child: Column(
          children: [
            Row(
              children: const [
                Text(
                  'Style Haircut',
                  style:  TextStyle(
                      color:AppStyles.grey,
                      fontFamily: 'font1',
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.bold,
                      fontSize: 15),
                ),
                SizedBox(width: 87,),
                Text(
                  '01',
                  style:  TextStyle(
                      color:AppStyles.grey,
                      fontFamily: 'font1',
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.bold,
                      fontSize: 15),
                ),
                 Spacer(),
                Text(
                  '\$25',
                  style:  TextStyle(
                      color:AppStyles.grey,
                      fontFamily: 'font1',
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.bold,
                      fontSize: 15),
                ),
              ],
            ),
            const SizedBox(height: 10,),
            Row(
              children: const [
                Text(
                  'Spa',
                  style:  TextStyle(
                      color:AppStyles.grey,
                      fontFamily: 'font1',
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.bold,
                      fontSize: 15),
                ),
                SizedBox(width: 150,),
                Text(
                  '01',
                  style:  TextStyle(
                      color:AppStyles.grey,
                      fontFamily: 'font1',
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.bold,
                      fontSize: 15),
                ),
                Spacer(),
                Text(
                  '\$250',
                  style:  TextStyle(
                      color:AppStyles.grey,
                      fontFamily: 'font1',
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.bold,
                      fontSize: 15),
                ),
              ],
            ),
            const SizedBox(height: 10,),
            const Divider(
              color:Colors.grey,
            ),
            const SizedBox(height: 10,),
            Row(
              children: const [
                Text(
                  'Subtotal',
                  style:  TextStyle(
                      color: AppStyles.grey,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.0,
                      fontFamily: 'font1',
                      fontSize: 15),
                ),
                Spacer(),
                Text(
                  '\$205',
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
                  'Discount by coupon',
                  style:  TextStyle(
                      color: AppStyles.grey,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.0,
                      fontFamily: 'font1',
                      fontSize: 15),
                ),
                Spacer(),
                Text(
                  '-\$10',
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
            const Divider(
              color:Colors.grey,
            ),
            Row(
              children: const [
                Text(
                  'Total',
                  style:  TextStyle(
                      color: AppStyles.grey,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'font1',
                      letterSpacing: 0.0,
                      fontSize: 15),
                ),Spacer(),
                Text(
                  '\$195',
                  style:  TextStyle(
                      color: AppStyles.grey,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'font1',
                      letterSpacing: 0.0,
                      fontSize: 15),
                ),
              ],
            ),
          ],
        ),
      );
  }
}
