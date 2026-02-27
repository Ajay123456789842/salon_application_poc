import 'package:flutter/material.dart';
import 'package:salon_user/apoinment/aporment.dart';
import 'package:salon_user/appstyle/app_styles.dart';
import 'package:salon_user/widget/BackWidget.dart';

class Search extends StatefulWidget {
  const Search({Key? key}) : super(key: key);

  @override
  State<Search> createState() => _SearchState();
}

class _SearchState extends State<Search> {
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
                  height: 190,
                  child: Column(
                    children: [
                      const SizedBox(
                        height: 50,
                      ),
                      const BackWidget(),
                      const SizedBox(
                        height: 15,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 15, right: 15),
                        child: TextFormField(
                          cursorColor: AppStyles.white,
                          decoration: InputDecoration(
                            border: const OutlineInputBorder(),
                            filled: true,
                            hintText: "Search for services...",
                            hintStyle: const TextStyle(
                                fontFamily: 'font1',
                                color: AppStyles.white,
                                letterSpacing: 0.0,
                                fontSize: 15),
                            prefixIcon: const Icon(
                              Icons.search,
                              color: AppStyles.white,
                            ),
                            contentPadding: const EdgeInsets.all(10),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30.0),
                              borderSide: BorderSide(
                                color: AppStyles.transperblue.withOpacity(0.7),
                                width: 2.0,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30.0),
                              borderSide: BorderSide(
                                  color:
                                      AppStyles.transperblue.withOpacity(0.7),
                                  width: 2.0),
                            ),
                          ),
                          autofocus: false,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Container(
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
              //   transform:Matrix4.translationValues(0,70,1),
              decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(40),
                    topRight: Radius.circular(40),
                  )),
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: Column(
                  children: [
                    _cardList(context),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _cardList(BuildContext context) {
    return Column(
      children: [
        const SizedBox(
          height: 30,
        ),
        Padding(
          padding: const EdgeInsets.only(left: 15,right: 15),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.asset('assets/images/image/2.png',
                          height: 90,
                          width: 130,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const Expanded(
                              flex: 2,
                              child: Text('King Spa Pro',
                                style: TextStyle(
                                  color: AppStyles.primaryMainColor,
                                  fontFamily: 'font1',
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                  //fontWeight: FontWeight.bold
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: const[
                                  Icon(
                                    Icons.location_on,
                                    size: 16,
                                    color: AppStyles.secondaryColor,
                                  ),
                                   Text('10km',
                                    style: TextStyle(
                                        color: AppStyles.grey,
                                        letterSpacing: 0.0,
                                        fontFamily: 'font1',
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 3,
                        ),
                        Row(
                          children:const [
                             Expanded(
                              flex: 10,
                              child: Text('Happy with life Beauty',
                                style: TextStyle(
                                  color: AppStyles.grey,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'font1',
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children:const [

                             Icon(
                              Icons.star,
                              color: AppStyles.secondaryColor,
                              size:
                                  18.0, // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
                            ),
                             Icon(
                              Icons.star,
                              color: AppStyles.secondaryColor,
                              size:
                                  18.0, // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
                            ),
                             Icon(
                              Icons.star,
                              color: AppStyles.secondaryColor,
                              size:
                                  18.0, // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
                            ),
                             Icon(
                              Icons.star,
                              color: AppStyles.secondaryColor,
                              size: 18.0, // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
                            ),
                            Icon(
                              Icons.star,
                              color: AppStyles.grey,
                              size:
                              20.0, // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Expanded(
                              flex: 2,
                              child:Text(
                                '9.00am - 7.00pm',
                                style: TextStyle(
                                    color: AppStyles.grey,
                                    fontFamily: 'font1',
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 0.0,
                                    fontSize: 13),
                              ),
                            ),
                            InkWell(
                              onTap: (){
                                Navigator.of(context).push(MaterialPageRoute(builder: (_)=>Apoiment()));
                              },
                              child: Container(
                                height: 30,
                                width: 110,
                                decoration: BoxDecoration(
                                    color: AppStyles.secondaryColor,
                                    borderRadius: BorderRadius.circular(20)),
                                child: const Center(
                                  child: Text(
                                    'Book Now',
                                    style: TextStyle(
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 10,
              ),
              const Divider(
                color: Colors.grey,
              )
            ],
          ),
        ),

        Padding(
          padding: const EdgeInsets.only(left: 15,right: 15,top: 10),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.asset('assets/images/image/1.png',
                          height: 90,
                          width: 130,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const Expanded(
                              flex: 2,
                              child: Text('Beauty for Girls',
                                style: TextStyle(
                                  color: AppStyles.primaryMainColor,
                                  fontFamily: 'font1',
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                  //fontWeight: FontWeight.bold
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: const[
                                  Icon(
                                    Icons.location_on,
                                    size: 16,
                                    color: AppStyles.secondaryColor,
                                  ),
                                  Text('8km',
                                    style: TextStyle(
                                        color: AppStyles.grey,
                                        letterSpacing: 0.0,
                                        fontFamily: 'font1',
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 3,
                        ),
                        Row(
                          children:const [
                            Expanded(
                              flex: 10,
                              child: Text('We care your beauty',
                                style: TextStyle(
                                  color: AppStyles.grey,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'font1',
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children:const [

                            Icon(
                              Icons.star,
                              color: AppStyles.secondaryColor,
                              size:
                              18.0, // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
                            ),
                            Icon(
                              Icons.star,
                              color: AppStyles.secondaryColor,
                              size:
                              18.0, // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
                            ),
                            Icon(
                              Icons.star,
                              color: AppStyles.secondaryColor,
                              size:
                              18.0, // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
                            ),
                            Icon(
                              Icons.star,
                              color: AppStyles.secondaryColor,
                              size:
                              18.0, // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
                            ),
                            Icon(
                              Icons.star,
                              color: AppStyles.grey,
                              size:
                              18.0, // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Expanded(
                              flex: 2,
                              child:Text(
                                '8:00am to 10:00pm',
                                style: TextStyle(
                                    color: AppStyles.grey,
                                    fontFamily: 'font1',
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 0.0,
                                    fontSize: 13),
                              ),
                            ),
                            InkWell(
                              onTap: (){
                                Navigator.of(context).push(MaterialPageRoute(builder: (_)=>Apoiment()));
                              },
                              child: Container(
                                height: 30,
                                width: 110,
                                decoration: BoxDecoration(
                                    color: AppStyles.secondaryColor,
                                    borderRadius: BorderRadius.circular(20)),
                                child: const Center(
                                  child: Text(
                                    'Book Now',
                                    style: TextStyle(
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 10,
              ),
              const Divider(
                color: Colors.grey,
              )
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 15,right: 15,top: 10),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.asset('assets/images/image/3.png',
                          height: 90,
                          width: 130,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const Expanded(
                              flex: 2,
                              child: Text('Women World Beauty',
                                style: TextStyle(
                                  color: AppStyles.primaryMainColor,
                                  fontFamily: 'font1',
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                  //fontWeight: FontWeight.bold
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: const[
                                  Icon(
                                    Icons.location_on,
                                    size: 16,
                                    color: AppStyles.secondaryColor,
                                  ),
                                  Text('9km',
                                    style: TextStyle(
                                        color: AppStyles.grey,
                                        letterSpacing: 0.0,
                                        fontFamily: 'font1',
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 3,
                        ),
                        Row(
                          children:const [
                            Expanded(
                              flex: 10,
                              child: Text('We care your skin care',
                                style: TextStyle(
                                  color: AppStyles.grey,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'font1',
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children:const [
                            Icon(
                              Icons.star,
                              color: AppStyles.secondaryColor,
                              size:
                              18.0, // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
                            ),
                            Icon(
                              Icons.star,
                              color: AppStyles.secondaryColor,
                              size:
                              18.0, // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
                            ),
                            Icon(
                              Icons.star,
                              color: AppStyles.secondaryColor,
                              size:
                              18.0, // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
                            ),
                            Icon(
                              Icons.star,
                              color: AppStyles.secondaryColor,
                              size:
                              18.0, // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
                            ),
                            Icon(
                              Icons.star,
                              color: AppStyles.grey,
                              size:
                              20.0, // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Expanded(
                              flex: 2,
                              child:Text(
                                '9.00am - 7.00pm',
                                style: TextStyle(
                                    color: AppStyles.grey,
                                    fontFamily: 'font1',
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 0.0,
                                    fontSize: 13),
                              ),
                            ),
                            InkWell(
                              onTap: (){
                                Navigator.of(context).push(MaterialPageRoute(builder: (_)=>Apoiment()));
                              },
                              child: Container(
                                height: 30,
                                width: 110,
                                decoration: BoxDecoration(
                                    color: AppStyles.secondaryColor,
                                    borderRadius: BorderRadius.circular(20)),
                                child: const Center(
                                  child: Text(
                                    'Book Now',
                                    style: TextStyle(
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 10,
              ),
              const Divider(
                color: Colors.grey,
              )
            ],
          ),
        ),
        // Padding(
        //   padding: const EdgeInsets.only(left: 15, right: 15),
        //   child: SizedBox(
        //     height: MediaQuery.of(context).size.height,
        //     width: MediaQuery.of(context).size.width,
        //     child: ListView.builder(
        //       itemCount: PopularParlourSearchList.list().length,
        //       physics: const NeverScrollableScrollPhysics(),
        //       itemBuilder: (context, index) {
        //         PopularParlourSearch PopularParlour1 =
        //             PopularParlourSearchList.list()[index];
        //         return Column(
        //           children: [
        //             const SizedBox(
        //               height: 10,
        //             ),
        //             Row(
        //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //               crossAxisAlignment: CrossAxisAlignment.start,
        //               children: [
        //                 Stack(
        //                   children: [
        //                     ClipRRect(
        //                       borderRadius: BorderRadius.circular(20),
        //                       child: Image.asset(
        //                         PopularParlour1.image,
        //                         height: 90,
        //                         width: 130,
        //                         fit: BoxFit.cover,
        //                       ),
        //                     ),
        //                   ],
        //                 ),
        //                 const SizedBox(
        //                   width: 10,
        //                 ),
        //                 Expanded(
        //                   child: Column(
        //                     crossAxisAlignment: CrossAxisAlignment.start,
        //                     children: [
        //                       Row(
        //                         mainAxisAlignment: MainAxisAlignment.start,
        //                         children: [
        //                           Expanded(
        //                             flex: 2,
        //                             child: Text(
        //                               PopularParlour1.name,
        //                               style: const TextStyle(
        //                                 color: AppStyles.primaryMainColor,
        //                                 fontFamily: 'font1',
        //                                 fontWeight: FontWeight.bold,
        //                                 fontSize: 18,
        //                                 //fontWeight: FontWeight.bold
        //                               ),
        //                             ),
        //                           ),
        //                           Expanded(
        //                             flex: 1,
        //                             child: Row(
        //                               mainAxisAlignment:
        //                                   MainAxisAlignment.start,
        //                               children: [
        //                                 const Icon(
        //                                   Icons.location_on,
        //                                   size: 16,
        //                                   color: AppStyles.secondaryColor,
        //                                 ),
        //                                 Text(
        //                                   PopularParlour1.km,
        //                                   style: const TextStyle(
        //                                       color: AppStyles.grey,
        //                                       letterSpacing: 0.0,
        //                                       fontFamily: 'font1',
        //                                       fontWeight: FontWeight.bold,
        //                                       fontSize: 15),
        //                                 ),
        //                               ],
        //                             ),
        //                           ),
        //                         ],
        //                       ),
        //                       const SizedBox(
        //                         height: 3,
        //                       ),
        //                       Row(
        //                         children: [
        //                           Expanded(
        //                             flex: 10,
        //                             child: Text(
        //                               PopularParlour1.title,
        //                               style: const TextStyle(
        //                                 color: AppStyles.grey,
        //                                 fontWeight: FontWeight.bold,
        //                                 fontFamily: 'font1',
        //                                 fontSize: 12,
        //                               ),
        //                             ),
        //                           ),
        //                         ],
        //                       ),
        //                       Row(
        //                         children: [
        //                           Text(
        //                             '${PopularParlour1.reviews}',
        //                             style: const TextStyle(
        //                                 color: AppStyles.grey,
        //                                 fontSize: AppStyles.extraSmallTextSize,
        //                                 fontFamily: 'font1',
        //                                 fontWeight: FontWeight.bold),
        //                           ),
        //                           const Icon(
        //                             Icons.star,
        //                             color: AppStyles.secondaryColor,
        //                             size:
        //                                 18.0, // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
        //                           ),
        //                           const Icon(
        //                             Icons.star,
        //                             color: AppStyles.secondaryColor,
        //                             size:
        //                                 18.0, // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
        //                           ),
        //                           const Icon(
        //                             Icons.star,
        //                             color: AppStyles.secondaryColor,
        //                             size:
        //                                 18.0, // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
        //                           ),
        //                           const Icon(
        //                             Icons.star,
        //                             color: AppStyles.secondaryColor,
        //                             size:
        //                                 18.0, // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
        //                           ),
        //                         ],
        //                       ),
        //                       Row(
        //                         mainAxisAlignment:
        //                             MainAxisAlignment.spaceBetween,
        //                         children: [
        //                           Expanded(
        //                             flex: 2,
        //                             child: Text(
        //                               PopularParlour1.open,
        //                               style: const TextStyle(
        //                                   color: AppStyles.grey,
        //                                   fontFamily: 'font1',
        //                                   fontWeight: FontWeight.bold,
        //                                   letterSpacing: 0.0,
        //                                   fontSize: 13),
        //                             ),
        //                           ),
        //                           Container(
        //                             height: 30,
        //                             width: 110,
        //                             decoration: BoxDecoration(
        //                                 color: AppStyles.secondaryColor,
        //                                 borderRadius:
        //                                     BorderRadius.circular(20)),
        //                             child: const Center(
        //                               child: Text(
        //                                 'Book Now',
        //                                 style: TextStyle(
        //                                   color: Colors.white,
        //                                 ),
        //                               ),
        //                             ),
        //                           )
        //                         ],
        //                       )
        //                     ],
        //                   ),
        //                 ),
        //               ],
        //             ),
        //             const SizedBox(
        //               height: 5,
        //             ),
        //             const Divider(
        //               color: Colors.grey,
        //             )
        //           ],
        //         );
        //       },
        //     ),
        //   ),
        // )
      ],
    );
  }
}
