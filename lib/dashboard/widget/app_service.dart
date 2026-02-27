import 'package:flutter/material.dart';
import 'package:salon_user/appstyle/app_styles.dart';
class AppServiceHome extends StatefulWidget {
  const AppServiceHome({Key? key}) : super(key: key);

  @override
  State<AppServiceHome> createState() => _AppServiceHomeState();
}

class _AppServiceHomeState extends State<AppServiceHome> {
  @override
  Widget build(BuildContext context) {
      return Padding(
        padding: const EdgeInsets.only(left: 10,right: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Column(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: AppStyles.white,
                  child: Image.asset('assets/images/home_service/hair_care.png',
                    height: 50,
                    fit: BoxFit.fitHeight,
                  ),
                ),SizedBox(height: 5,),
                const Text('Hair Care',
                  style:  TextStyle(
                      fontFamily: 'font1',
                      color: AppStyles.white,
                      letterSpacing: 0.0,
                      fontSize:15),)
              ],
            ),
            const Spacer(),
            Column(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: AppStyles.white,
                  child: Image.asset('assets/images/home_service/makeup.png',
                    height:45,
                    fit: BoxFit.fitHeight,
                  ),
                ),SizedBox(height: 5,),
                const Text('Makeover',
                  style:  TextStyle(
                      fontFamily: 'font1',
                      color: AppStyles.white,
                      letterSpacing: 0.0,
                      fontSize:15),)
              ],
            ),
            const Spacer(),
            Column(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: AppStyles.white,
                  child: Image.asset('assets/images/home_service/skincare.png',
                    height: 50,
                    fit: BoxFit.fitHeight,
                  ),
                ),
                SizedBox(height: 5,),
                const Text('Skin Care',
                  style:  TextStyle(
                      fontFamily: 'font1',
                      color: AppStyles.white,
                      letterSpacing: 0.0,
                      fontSize:15),)
              ],
            ),
            const Spacer(),
            Column(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: AppStyles.white,
                  child: Image.asset('assets/images/home_service/facial_treatment.png',
                    height: 45,
                    fit: BoxFit.fitHeight,
                  ),
                ),SizedBox(height: 5,),
                const Text('Facial',
                  style:  TextStyle(
                      fontFamily: 'font1',
                      color: AppStyles.white,
                      letterSpacing: 0.0,
                      fontSize:15),)
              ],
            ),
          ],
        ),
      );
    }
}
