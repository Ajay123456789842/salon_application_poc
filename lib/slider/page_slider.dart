import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:salon_user/appstyle/app_styles.dart';
import 'package:salon_user/auth/IntroScreen.dart';
import 'package:salon_user/data/all_list.dart';

class TestSlider extends StatefulWidget {
  const TestSlider({Key? key}) : super(key: key);

  @override
  State<TestSlider> createState() => _TestSliderState();
}

class _TestSliderState extends State<TestSlider> {
  int currentIndex = 0;
  final PageController _SliderControler = PageController(initialPage: 0);
  // @override
  // void initState(){
  //   super.initState();
  //  Timer.periodic(Duration(seconds: 5), (Timer timer) {
  //    if (currentIndex < 2){
  //      currentIndex++;
  //    }else{
  //      currentIndex =0;
  //    }
  //
  //  });
  // }
  // @override
  // void dispose(){
  //   super.dispose();
  //   _SliderControler?.dispose();
  // }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
                controller: _SliderControler,
                itemCount: SliderView.length,
                onPageChanged: (int index) {
                  setState(() {
                    currentIndex = index;
                  });
                },
                itemBuilder: (_, i) {
                  return SingleChildScrollView(
                    scrollDirection: Axis.vertical,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 20, right: 20),
                      child: Column(
                        children: [
                          const SizedBox(
                            height: 50,
                          ),
                          Image.asset(
                            SliderView[i].image,
                            height: 250,
                            fit: BoxFit.fitHeight,
                          ),
                          const SizedBox(
                            height: 30,
                          ),
                          Text(
                            SliderView[i].title,
                            style: GoogleFonts.inter(
                              textStyle: const TextStyle(
                                  color: AppStyles.black,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.bold,
                                  fontSize: AppStyles.fullTextSize),
                            ),
                          ),
                          const SizedBox(
                            height: 30,
                          ),
                          Text(
                            SliderView[i].title2,
                            style: GoogleFonts.inter(
                              textStyle: const TextStyle(
                                  color: AppStyles.black,
                                  letterSpacing: 0.0,
                                  fontSize: AppStyles.extralargeTextSize),
                            ),
                          ),
                          Text(
                            SliderView[i].title3.toString(),
                            style: GoogleFonts.inter(
                              textStyle: const TextStyle(
                                  color: AppStyles.black,
                                  letterSpacing: 0.0,
                                  fontSize: AppStyles.extralargeTextSize),
                            ),
                          ),
                          // Text(
                          //   SliderView[i].title4,
                          //   style: GoogleFonts.inter(
                          //     textStyle: const TextStyle(
                          //         color: AppStyles.black,
                          //         letterSpacing: 0.0,
                          //         fontSize: AppStyles.extralargeTextSize),
                          //   ),
                          // ),
                          const SizedBox(
                            height: 40,
                          ),
                          SizedBox(
                            width: 370.0,
                            height: 50.0,
                            child: TextButton(
                              onPressed: () {
                                if (currentIndex == SliderView.length - 1) {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (_) => const IntroScreen()));
                                }
                                _SliderControler.nextPage(
                                    duration: const Duration(microseconds: 10),
                                    curve: Curves.bounceIn);
                              },
                              style: ButtonStyle(
                                  backgroundColor: MaterialStateProperty.all(
                                      AppStyles.secondaryColor),
                                  shape: MaterialStateProperty.all(
                                    RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(30.0)),
                                  )),
                              child: Text(
                                currentIndex == SliderView.length - 1
                                    ? "Next"
                                    : "Next",
                                style: GoogleFonts.inter(
                                  textStyle: const TextStyle(
                                      color: AppStyles.white,
                                      letterSpacing: 0.0,
                                      fontSize: 18),
                                ),
                              ),
                              //   color: AppStyles.buttonprimaryColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
          ),
          const SizedBox(
            height: 10,
          ),
          Container(
            margin: const EdgeInsets.all(20),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Spacer(),
                  Row(
                    children: List.generate(
                      SliderView.length,
                      (index) => buildDot(index, context),
                    ),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(MaterialPageRoute(
                          builder: (context) => const IntroScreen()));
                    },
                    child: Text(
                      'Skip',
                      style: GoogleFonts.inter(
                        textStyle: const TextStyle(
                            letterSpacing: 0.0,
                            color: AppStyles.primaryMainColor,
                            fontWeight: FontWeight.bold,
                            fontSize: AppStyles.extraSmallTextSize),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Container buildDot(int index, BuildContext context) {
    return Container(
      height: 10,
      width: currentIndex == index ? 10 : 10,
      margin: const EdgeInsets.only(left: 5),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: currentIndex == index ? const Color(0xFFF5743B) : Colors.grey),
    );
  }
}
