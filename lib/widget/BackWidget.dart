import 'package:flutter/material.dart';
import 'package:salon_user/appstyle/app_styles.dart';

class BackWidget extends StatefulWidget {
  const BackWidget({Key? key}) : super(key: key);

  @override
  State<BackWidget> createState() => _BackWidgetState();
}

class _BackWidgetState extends State<BackWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
        child: Row(
          children: [
             MaterialButton(
                shape: const CircleBorder(),
                color: AppStyles.white,
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: const Icon(
                  Icons.keyboard_backspace,
                  size: 30,
                  color:AppStyles.secondaryColor,
                ),
              ),
          ],
        ),
    );
  }
}
