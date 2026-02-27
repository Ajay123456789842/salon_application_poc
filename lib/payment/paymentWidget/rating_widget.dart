import 'package:flutter/material.dart';
import 'package:salon_user/appstyle/app_styles.dart';
class RatingWidget extends StatefulWidget {
  const RatingWidget({Key? key}) : super(key: key);

  @override
  State<RatingWidget> createState() => _RatingWidgetState();
}

class _RatingWidgetState extends State<RatingWidget> {
  @override
  Widget build(BuildContext context) {
      return Padding(
        padding: const EdgeInsets.only(left: 10,right: 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const Align(
              alignment: Alignment.topLeft,
              child: Text(
                'Giving your Rating ',
                style:  TextStyle(
                    color: AppStyles.primaryMainColor,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'font1',
                    letterSpacing: 0.5,
                    fontSize: 20),
              ),
            ),
            const SizedBox(height: 10,),
            Row(
              children: const [
                Text(
                  'Behaviour ',
                  style:  TextStyle(
                      color: AppStyles.grey,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'font1',
                      letterSpacing: 0.5,
                      fontSize: 15),
                ),Spacer(),
                Icon(
                  Icons.star,
                  color: AppStyles.secondaryColor,
                  size: 20.0,
                  // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
                ),
                Icon(
                  Icons.star,
                  color: AppStyles.secondaryColor,
                  size:
                  20.0, // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
                ),
                Icon(
                  Icons.star,
                  color: AppStyles.secondaryColor,
                  size:
                  20.0, // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
                ),
                Icon(
                  Icons.star,
                  color: AppStyles.secondaryColor,
                  size:
                  20.0, // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
                ),
                Icon(
                  Icons.star,
                  color: AppStyles.secondaryColor,
                  size:
                  20.0, // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
                ),
              ],
            ),
            const SizedBox(height: 10,),
            Row(
              children: const [
                Text(
                  'Price',
                  style:  TextStyle(
                      color: AppStyles.grey,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'font1',
                      letterSpacing: 0.5,
                      fontSize: 15),
                ),Spacer(),
                Icon(
                  Icons.star,
                  color: AppStyles.secondaryColor,
                  size: 20.0,
                  // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
                ),
                Icon(
                  Icons.star,
                  color: AppStyles.secondaryColor,
                  size:
                  20.0, // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
                ),
                Icon(
                  Icons.star,
                  color: AppStyles.secondaryColor,
                  size:
                  20.0, // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
                ),
                Icon(
                  Icons.star,
                  color: AppStyles.secondaryColor,
                  size:
                  20.0, // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
                ),
                Icon(
                  Icons.star,
                  color: AppStyles.secondaryColor,
                  size:
                  20.0, // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
                ),
              ],
            ),
            const SizedBox(height: 10,),
            Row(
              children: const [
                Text(
                  'Skill',
                  style:  TextStyle(
                      color: AppStyles.grey,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'font1',
                      letterSpacing: 0.5,
                      fontSize: 15),
                ),Spacer(),
                Icon(
                  Icons.star,
                  color: AppStyles.secondaryColor,
                  size: 20.0,
                  // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
                ),
                Icon(
                  Icons.star,
                  color: AppStyles.secondaryColor,
                  size:
                  20.0, // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
                ),
                Icon(
                  Icons.star,
                  color: AppStyles.secondaryColor,
                  size:
                  20.0, // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
                ),
                Icon(
                  Icons.star,
                  color: AppStyles.secondaryColor,
                  size:
                  20.0, // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
                ),
                Icon(
                  Icons.star,
                  color: AppStyles.secondaryColor,
                  size:
                  20.0, // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
                ),
              ],
            )
          ],
        ),
      );

  }
}
