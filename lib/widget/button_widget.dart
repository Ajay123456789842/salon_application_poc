import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:salon_user/appstyle/app_styles.dart';
class Button extends StatelessWidget {
  final String title;
  final  VoidCallback onClick;
  const Button({Key? key, required this.title, required this.onClick}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 55,
      width: 370,
      child: TextButton(
        style: ButtonStyle(
            backgroundColor: MaterialStateProperty.all(
                AppStyles.secondaryColor
            ),
            shape:MaterialStateProperty.all(
              RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30.0)),
            )
        ),
        onPressed:
        onClick,
        // shape: RoundedRectangleBorder(
        //     borderRadius: BorderRadius.circular(30)),
        child: Text(title,
          style: GoogleFonts.inter(
            textStyle: const TextStyle(
                color:  AppStyles.white,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.0,
                fontSize:20),
          ),
        ),
        //  color:AppStyles.buttonprimaryColor,
      ),
    );
  }
}
