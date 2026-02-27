import 'package:flutter/material.dart';
import 'package:salon_user/appstyle/app_styles.dart';

class AmountContainer extends StatefulWidget {
  const AmountContainer({Key? key}) : super(key: key);

  @override
  State<AmountContainer> createState() => _AmountContainerState();
}

class _AmountContainerState extends State<AmountContainer> {
  @override
  Widget build(BuildContext context) {
      return Container(
        height: 40,
        width: MediaQuery.of(context).size.width,
        decoration: const BoxDecoration(
            color: AppStyles.transperblue
        ),
        child: Padding(
          padding: const EdgeInsets.only(left: 15.0,right: 15),
          child: Row(
            children: const [
              Text(
                'Service',
                style:  TextStyle(
                    color:AppStyles.secondaryColor,
                    letterSpacing: 0.0,
                    fontFamily: 'font1',
                    fontWeight: FontWeight.bold,
                    fontSize:20),
              ),
              Spacer(),
              Text(
                'Quantity',
                style:  TextStyle(
                    color:AppStyles.secondaryColor,
                    fontFamily: 'font1',
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.bold,
                    fontSize: 20),
              ),
              Spacer(),
              Text(
                'Price',
                style:  TextStyle(
                    color:AppStyles.secondaryColor,
                    fontFamily: 'font1',
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.bold,
                    fontSize:20),
              ),
            ],
          ),
        ),
      );
    }
  }
