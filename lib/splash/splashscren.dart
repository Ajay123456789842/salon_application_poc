import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:salon_user/slider/page_slider.dart';

// ignore: camel_case_types
class loading extends StatefulWidget {
  const loading({Key? key}) : super(key: key);

  @override
  State<loading> createState() => _loadingState();
}

// ignore: camel_case_types
class _loadingState extends State<loading> {
  @override
  void initState() {
    super.initState();
    _navigatehome();
  }

  _navigatehome() async {
    await Future.delayed(const Duration(seconds: 4), () {});
    Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (_) => const TestSlider()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF454D7D),
      body: SizedBox(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/logo.png',
              height: 130,
              fit: BoxFit.fitHeight,
            ),
            const SizedBox(
              height: 10,
            ),
            Text(
              'Smart Salon',
              style: GoogleFonts.besley(
                textStyle: const TextStyle(
                    color: Colors.white,
                    letterSpacing: 0.0,
                    fontFamily: 'font1',
                    fontSize: 50,
                    fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
