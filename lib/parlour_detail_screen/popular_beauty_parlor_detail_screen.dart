import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:salon_user/apoinment/aporment.dart';
import 'package:salon_user/appstyle/app_styles.dart';
import 'package:salon_user/widget/BackWidget.dart';
class parlordetailscreen extends StatefulWidget {
  final  image,name,address,rivew;
  const parlordetailscreen({Key? key,
    required this.image,required this.name,required this.address,required this.rivew
  }) : super(key: key);

  @override
  State<parlordetailscreen> createState() => _parlordetailscreenState();
}

class _parlordetailscreenState extends State<parlordetailscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppStyles.primaryMainColor,
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
       // height: MediaQuery.of(context).size.height,
      //  width: MediaQuery.of(context).size.width,
        child: Column(
          children: [
            Stack(
              children: [
                Container(
                  color: AppStyles.primaryMainColor,
                  height:  150,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      SizedBox(height: 70,),
                      BackWidget(),
                    ],
                  ),
                  //height: MediaQuery.of(context).size.height,
                ),
              ],
            ),
            Container(
             // height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
            //  transform:Matrix4.translationValues(0,150,1),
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20,),
                    _image(context),
                    _DetailContain(context),
                    const SizedBox(height: 15,),
                    _appServices(context),
                    _Gallry(context),

                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _image(BuildContext context){
    return  Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Flexible(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10.0),
              child: Container(
                decoration: const BoxDecoration(
                    color: AppStyles.white,
                    borderRadius: BorderRadius.only(
                      bottomRight: Radius.circular(10),
                      bottomLeft: Radius.circular(10),
                      topRight: Radius.circular(10),
                      topLeft: Radius.circular(10),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color:AppStyles.grey,
                        blurRadius:4,
                      )
                    ]
                ),
                child: Stack(
                  children: [
                    Image.asset(
                      widget.image,
                      height: 220,
                      width: MediaQuery.of(context).size.width,
                      fit: BoxFit.cover,
                    ),
                    Positioned(
                      bottom: 10.0,
                      right: 10,
                      child:ButtonTheme(
                      height: 40,
                      minWidth: 80,
                      child: ElevatedButton(
                        style: ButtonStyle(
                            backgroundColor: MaterialStateProperty.all(const Color(0xFFF5743B)),
                            shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                                RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(18.0),
                                )
                            )
                        ),
                        onPressed:
                            (){
                          Navigator.push(context,
                              MaterialPageRoute(builder: (context) => const Apoiment()));

                        },
                        child: Text('Book Now',
                          style: GoogleFonts.inter(
                            textStyle: const TextStyle(
                                color:  AppStyles.white,
                                letterSpacing: 0.0,
                                fontSize: 18),
                          ),
                        ),
                      ),
                     ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
    );
  }
  Widget _DetailContain(BuildContext context){
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height:15,),
         Text(widget.name,
          style:  const TextStyle(
              fontFamily: 'font1',
              color: AppStyles.primaryMainColor,
              fontWeight: FontWeight.bold,
              fontSize: AppStyles.extralargeTextSize),
        ),
        const SizedBox(height:5,),
        Align(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children:  [
              const Icon(
                Icons.star,
                color: AppStyles.secondaryColor,
                size: 20.0,
                // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
              ),
              const Icon(
                Icons.star,
                color: AppStyles.secondaryColor,
                size:
                20.0, // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
              ),
              const Icon(
                Icons.star,
                color: AppStyles.secondaryColor,
                size:
                20.0, // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
              ),
              const Icon(
                Icons.star,
                color: AppStyles.secondaryColor,
                size:
                20.0, // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
              ),
              const Icon(
                Icons.star,
                color: AppStyles.grey,
                size:
                20.0, // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
              ),
              const SizedBox(
                width: 5,
              ),
              Text(widget.rivew,
                style: const TextStyle(
                    fontFamily: 'font1',
                    color: AppStyles.secondaryColor,
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.bold,
                    fontSize:AppStyles.extraSmallTextSize),
              ),
              const Text(
                "(100 reviews)",
                style: TextStyle(
                    fontFamily: 'font1',
                    color: AppStyles.grey,
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.bold,
                    fontSize:AppStyles.extraSmallTextSize),
              ),
            ],
          ),
        ),
        const SizedBox(height:5,),
        Row(
          children: [
            const Icon(Icons.location_on,
            color:AppStyles.grey,
              size: 18,
            ),
            const SizedBox(width: 5,),
            Flexible(
              child: Text(widget.address,
                style: const TextStyle(
                    fontFamily: 'font1',
                    color: AppStyles.grey,
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.bold,
                    fontSize:12),
              ),
            )
          ],
        ),
        const SizedBox(height:5,),
        Row(
          children: const [
            Icon(Icons.watch_later,
            color: AppStyles.grey,
              size: 15,
            ),
            SizedBox(width: 8,),
            Flexible(
              child: Text('9:00am - 7:00pm',
                style: TextStyle(
                    fontFamily: 'font1',
                    color: AppStyles.grey,
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.bold,
                    fontSize:13),
              ),
            )
          ],
        ),
        const SizedBox(height: 5,),
        const Divider(
          color: Colors.grey,
        ),
        const SizedBox(height:5,),
        const Text('Services',
          style:  TextStyle(
              fontFamily: 'font1',
              color: AppStyles.primaryMainColor,
              fontWeight: FontWeight.bold,
              fontSize: AppStyles.extralargeTextSize),
        ),
      ],
    );
  }
  Widget _appServices (BuildContext context){
    return Padding(
      padding: const EdgeInsets.only(left: 10,right: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Column(
            children: [
              Container(
                decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      bottomRight: Radius.circular(30),
                      bottomLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                      topLeft: Radius.circular(30),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color:AppStyles.grey,
                        blurRadius: 4,
                      )
                    ]
                ),
                child: CircleAvatar(
                  radius: 30,
                  backgroundColor: AppStyles.white,
                  child: GestureDetector(
                    onTap: (){
                   //   Navigator.of(context).push(MaterialPageRoute(builder: (context)=>const Test()));
                    },
                    child: Image.asset('assets/images/home_service/hair_care.png',
                      height: 50,
                      fit: BoxFit.fitHeight,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 5,),
              const Text('Hair Care',
                style:  TextStyle(
                    fontFamily: 'font1',
                    color: AppStyles.secondaryColor,
                    fontWeight:FontWeight.bold,
                  fontSize:13,

                ),)
            ],
          ),
          const Spacer(),
          Column(
            children: [
              Container(
                decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      bottomRight: Radius.circular(30),
                      bottomLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                      topLeft: Radius.circular(30),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color:AppStyles.grey,
                        blurRadius: 4,
                      )
                    ]
                ),
                child: CircleAvatar(
                  radius: 30,
                  backgroundColor: AppStyles.white,
                  child: Image.asset('assets/images/home_service/makeup.png',
                    height:45,
                    fit: BoxFit.fitHeight,
                  ),
                ),
              ),
              const SizedBox(height: 5,),
              const Text('Makeover',
                style:  TextStyle(
                    fontFamily: 'font1',
                    color: AppStyles.secondaryColor,
                    fontWeight:FontWeight.bold,
                    fontSize:13,
                ),)
            ],
          ),
          const Spacer(),
          Column(
            children: [
              Container(
                decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      bottomRight: Radius.circular(30),
                      bottomLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                      topLeft: Radius.circular(30),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color:AppStyles.grey,
                        blurRadius: 4,
                      )
                    ]
                ),
                child: Container(
                  decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        bottomRight: Radius.circular(30),
                        bottomLeft: Radius.circular(30),
                        topRight: Radius.circular(30),
                        topLeft: Radius.circular(30),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color:AppStyles.grey,
                          blurRadius: 4,
                        )
                      ]
                  ),
                  child: CircleAvatar(

                    radius: 30,
                    backgroundColor: AppStyles.white,
                    child: Image.asset('assets/images/home_service/skincare.png',
                      height: 50,
                      fit: BoxFit.fitHeight,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 5,),
              const Text('Skin Care',
                style:  TextStyle(
                    fontFamily: 'font1',
                    color: AppStyles.secondaryColor,
                    fontWeight:FontWeight.bold,
                  fontSize:13,
                ),)
            ],
          ),
          const Spacer(),
          Column(
            children: [
              Container(
                decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      bottomRight: Radius.circular(30),
                      bottomLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                      topLeft: Radius.circular(30),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color:AppStyles.grey,
                        blurRadius: 4,
                      )
                    ]
                ),
                child: CircleAvatar(
                  radius: 30,
                  backgroundColor: AppStyles.white,
                  child: Image.asset('assets/images/home_service/facial_treatment.png',
                    height: 45,
                    fit: BoxFit.fitHeight,
                  ),
                ),
              ),
              const SizedBox(height: 5,),
              const Text('Facial',
                style:  TextStyle(
                    fontFamily: 'font1',
                    color: AppStyles.secondaryColor,
                    fontWeight:FontWeight.bold,
                  fontSize:13,
                ),)
            ],
          ),
        ],
      ),
    );
  }
  Widget _Gallry(BuildContext context){
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height:20,),
        const Text('Gallery',
          style:  TextStyle(
              fontFamily: 'font1',
              color: AppStyles.primaryMainColor,
              fontWeight: FontWeight.bold,
              fontSize: AppStyles.extralargeTextSize),
        ),
        const SizedBox(height:10,),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Flexible(
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset('assets/images/image/2.png',
                      height: 130,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 10,),
                  Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.asset('assets/images/image/3.png',
                          height:90,
                          width:80,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 5,),
                      Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: Image.asset('assets/images/image/1.png',
                              height:90,
                              width:70,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                ],
              ),
            ),
            const SizedBox(width:10,),
            Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.asset('assets/images/image/4.png',
                    height: 100,
                    width:180,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height:10,),
                Column(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset('assets/images/image/3.png',
                        height: 130,
                        width:180,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        )
      ],
    );
  }
}
