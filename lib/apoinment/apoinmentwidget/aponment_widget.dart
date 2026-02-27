import 'package:flutter/material.dart';
import 'package:salon_user/appstyle/app_styles.dart';

class ApoinmentWidget extends StatefulWidget {
  const ApoinmentWidget({Key? key}) : super(key: key);

  @override
  State<ApoinmentWidget> createState() => _ApoinmentWidgetState();
}

class _ApoinmentWidgetState extends State<ApoinmentWidget> {
  int id = 1;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(
          height: 20,
        ),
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
          height: 30,
        ),
        Column(
          children: const [
            Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding: EdgeInsets.only(left: 20.0),
                child: Text(
                  "Customer Type",
                  style: TextStyle(
                      color: AppStyles.primaryMainColor,
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.bold,
                      fontSize: 20),
                ),
              ),
            ),
          ],
        ),
        Row(
          children: [
            const SizedBox(
              width: 8,
            ),
            Radio(
                value: 1,
                activeColor: AppStyles.secondaryColor,
                groupValue: id,
                onChanged: (val) {
                  setState(() {
                    id = 1;
                  });
                }),
            Text(
              'Man',
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: id == 1
                      ? AppStyles.secondaryColor
                      : AppStyles.primaryMainColor,
                  fontFamily: 'font1',
                  letterSpacing: 0.0,
                  fontSize: 15),
            ),
            Radio(
                value: 2,
                groupValue: id,
                activeColor: AppStyles.secondaryColor,
                onChanged: (val) {
                  setState(() {
                    id = 2;
                  });
                }),
            Text(
              'Woman',
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: id == 2
                      ? AppStyles.secondaryColor
                      : AppStyles.primaryMainColor,
                  fontFamily: 'font1',
                  letterSpacing: 0.0,
                  fontSize: 15),
            ),
            Radio(
                value: 3,
                groupValue: id,
                activeColor: AppStyles.secondaryColor,
                onChanged: (val) {
                  setState(() {
                    id = 3;
                  });
                }),
            Text(
              'Others',
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: id == 3
                      ? AppStyles.secondaryColor
                      : AppStyles.primaryMainColor,
                  fontFamily: 'font1',
                  letterSpacing: 0.0,
                  fontSize: 15),
            ),
          ],
        ),
        const SizedBox(
          height: 5,
        ),
        const Align(
          alignment: Alignment.topLeft,
          child: Padding(
            padding: EdgeInsets.only(left: 20.0),
            child: Text(
              "Select Service",
              style: TextStyle(
                  color: AppStyles.primaryMainColor,
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.bold,
                  fontSize: 20),
            ),
          ),
        ),
        const SizedBox(
          height: 10,
        ),
      ],
    );
  }
}
