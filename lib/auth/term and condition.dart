import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:salon_user/appstyle/app_styles.dart';
import 'package:salon_user/widget/BackWidget.dart';

class TermAndCondition extends StatefulWidget {
  const TermAndCondition({Key? key}) : super(key: key);

  @override
  State<TermAndCondition> createState() => _TermAndConditionState();
}

class _TermAndConditionState extends State<TermAndCondition> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppStyles.primaryMainColor,
      body: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            children: [
              Stack(
                children: [
                  Container(
                    color: AppStyles.primaryMainColor,
                    // color: AppStyles.primaryMainColor,
                    height: 150,
                  ),
                  SizedBox(
                    width: MediaQuery.of(context).size.width,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        SizedBox(height: 70,),
                        BackWidget(),
                      ],
                    ),
                  ),
                ],
              ),
              Container(
                width: MediaQuery.of(context).size.width,
                decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(40),
                      topRight:Radius.circular(40) ,
                    )
                ),
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Column(
                    children: [
                      const SizedBox(height: 15,),
                      const Text('Term & Condition',
                        style: const TextStyle(
                            fontFamily: 'font1',
                            color:AppStyles.secondaryColor,
                            fontWeight: FontWeight.bold,
                            fontSize: AppStyles.fullTextSize),
                      ),
                      SizedBox(height: 30,),
                      _helpcontaim(context)
                    ],
                  ),
                ),
              ),
            ],
          )

      ),
    );
  }
  Widget _helpcontaim(BuildContext context){
    return SizedBox(
      height: MediaQuery.of(context).size.height,
      child: Column(
        children: [
          Text("Lorem Ispum is simple dummy text of the printing and typesetting industry. Lorem has been the industry's standard dummy text every since the 1500s, when an unknow printer took a galley of type and scrambled it to make a type specimen book",
              style:  TextStyle(
                  fontFamily: 'font1',
                  color: AppStyles.black.withOpacity(0.7),
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.0,
                  fontSize:15)
          ),
          SizedBox(height: 10,),
          Text("Lorem Ispum is simple dummy text of the printing and typesetting industry. Lorem has been the industry's standard dummy text every since the 1500s, when an unknow printer took a galley of type and scrambled it to make a type specimen book",
              style:  TextStyle(
                  fontFamily: 'font1',
                  color: AppStyles.black.withOpacity(0.7),
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.0,
                  fontSize:15)
          ),
          SizedBox(height: 10,),
          Text("Lorem Ispum is simple dummy text of the printing and typesetting industry. Lorem has been the industry's standard dummy text every since the 1500s, when an unknow printer took a galley of type and scrambled it to make a type specimen book",
              style:  TextStyle(
                  fontFamily: 'font1',
                  color: AppStyles.black.withOpacity(0.7),
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.0,
                  fontSize:15)
          ),
          SizedBox(height: 10,),
          Text("Lorem Ispum is simple dummy text of the printing and typesetting industry. Lorem has been the industry's standard dummy text every since the 1500s, when an unknow printer took a galley of type and scrambled it to make a type specimen book",
              style:  TextStyle(
                  fontFamily: 'font1',
                  color: AppStyles.black.withOpacity(0.7),
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.0,
                  fontSize:15)
          ),
          SizedBox(height: 10,),
          Text("Lorem Ispum is simple dummy text of the printing and typesetting industry. Lorem has been the industry's standard dummy text every since the 1500s, when an unknow printer took a galley of type and scrambled it to make a type specimen book",
              style:  TextStyle(
                  fontFamily: 'font1',
                  color: AppStyles.black.withOpacity(0.7),
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.0,
                  fontSize:15)
          ),
          Column(
            children: [
              const SizedBox(height: 13,),
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: Row(
                  children: [
                    SizedBox(
                      height: 40,
                      width: 150,
                      child: TextButton(
                        onPressed:
                            (){
                          Navigator.of(context).pop();

                        },
                        style: ButtonStyle(
                            backgroundColor: MaterialStateProperty.all(
                                AppStyles.secondaryColor
                            ),
                            shape:MaterialStateProperty.all(
                              RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20.0)),
                            )
                        ),
                        child: Text('Accept',
                          style: GoogleFonts.inter(
                            textStyle: const TextStyle(
                                color:  AppStyles.white,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 0.0,
                                fontSize: 18),
                          ),
                        ),
                      ),
                    ),
                    const Spacer(),
                    SizedBox(
                      height: 40,
                      width: 150,
                      child: TextButton(
                        onPressed:
                            (){
                          Navigator.of(context).pop();

                        },
                        style: ButtonStyle(
                            backgroundColor: MaterialStateProperty.all(
                                AppStyles.secondaryColor
                            ),
                            shape:MaterialStateProperty.all(
                              RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30.0)),
                            )
                        ),
                        child: Text('Dislike',
                          style: GoogleFonts.inter(
                            textStyle: const TextStyle(
                                color:  AppStyles.white,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 0.0,
                                fontSize: 18),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
