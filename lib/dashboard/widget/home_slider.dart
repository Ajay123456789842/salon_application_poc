import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:salon_user/appstyle/app_styles.dart';
import 'package:salon_user/data/all_list.dart';
import 'package:salon_user/parlour_detail_screen/popular_beauty_parlor_detail_screen.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class HomeSlider extends StatefulWidget {
  const HomeSlider({Key? key}) : super(key: key);

  @override
  State<HomeSlider> createState() => _HomeSliderState();
}

class _HomeSliderState extends State<HomeSlider> {
  int activeIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(left: 10.0),
          child: Text(
            'Recommended for you',
            style: TextStyle(
                fontFamily: 'font1',
                color: AppStyles.black,
                letterSpacing: 0.0,
                fontWeight: FontWeight.bold,
                fontSize: 20),
          ),
        ),
        const SizedBox(
          height: 3,
        ),
        _popularParlourWidget(context)
        //_slider(context)
      ],
    );
  }

  Widget _popularParlourWidget(BuildContext context) {
    return SizedBox(
      height: 220,
      width: MediaQuery.of(context).size.width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.only(left: 10),
            child: SizedBox(
              height: 210,
              width: MediaQuery.of(context).size.width,
              child: ListView.builder(
                itemCount: PopularParlourList.list().length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  PopularParlour popularParlour =
                      PopularParlourList.list()[index];
                  return Padding(
                    padding: const EdgeInsets.only(right: 20),
                    child: GestureDetector(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                            height: 150,
                            width: 180,
                            child: Stack(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Image.asset(
                                    popularParlour.image,
                                    height: 150,
                                    width: 180,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                Positioned(
                                  bottom: 20.0,
                                  left: 10,
                                  child: Row(
                                    children: [
                                      Container(
                                        height: 25,
                                        width: 50,
                                        decoration: BoxDecoration(
                                            color: AppStyles.secondaryColor,
                                            borderRadius:
                                                BorderRadius.circular(13)),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            const Icon(
                                              Icons.star,
                                              color: Colors.white,
                                              size: 15,
                                            ),
                                            Text(
                                              popularParlour.rating,
                                              style: const TextStyle(
                                                  color: Colors.white,
                                                  // fontSize: Dimensions.smallTextSize,
                                                  fontWeight: FontWeight.bold),
                                            )
                                          ],
                                        ),
                                      ),
                                      const SizedBox(
                                        width: 10,
                                      ),
                                      Container(
                                        height: 25,
                                        width: 50,
                                        decoration: BoxDecoration(
                                            color: AppStyles.white,
                                            borderRadius:
                                                BorderRadius.circular(13)),
                                        child: Center(
                                          child: Text(
                                            popularParlour.status,
                                            style: const TextStyle(
                                                color: Colors.black,
                                                // fontSize: Dimensions.smallTextSize,
                                                fontWeight: FontWeight.bold),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                          Column(
                            children: [
                              Text(
                                popularParlour.name,
                                style: const TextStyle(
                                    color: AppStyles.black,
                                    fontSize: AppStyles.smallTextSize,
                                    fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              Text(
                                popularParlour.location,
                                style: const TextStyle(
                                  color: Colors.black,
                                  fontSize: AppStyles.smallTextSize,
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                      onTap: () {
                        Navigator.of(context).push(MaterialPageRoute(
                            builder: (context) => parlordetailscreen(
                                  image: popularParlour.image,
                              name: popularParlour.name,
                              address: popularParlour.address,
                              rivew: popularParlour.rating,
                                )));
                      },
                    ),
                  );
                },
              ),
            ),
          )
        ],
      ),
    );
  }

  // Widget _slider(BuildContext context) {
  //   return Column(
  //     children: [
  //       SizedBox(
  //         height: 250,
  //         child: CarouselSlider(
  //           options: CarouselOptions(
  //             onPageChanged: ((index, reason) =>
  //                 setState(() => activeIndex = index)),
  //             height: 180,
  //             initialPage: 0,
  //             enlargeCenterPage: false,
  //             autoPlay: true,
  //             scrollDirection: Axis.horizontal,
  //             reverse: false,
  //           ),
  //           items: [
  //             Container(
  //               width: 250,
  //               decoration: BoxDecoration(
  //                   color: AppStyles.white,
  //                   borderRadius: BorderRadius.circular(15),
  //                   boxShadow: const [
  //                     BoxShadow(
  //                       color: Colors.grey,
  //                       blurRadius: 4,
  //                     ),
  //                   ]),
  //               child: Padding(
  //                 padding: const EdgeInsets.only(left: 10, right: 10),
  //                 child: Column(
  //                   crossAxisAlignment: CrossAxisAlignment.start,
  //                   children: [
  //                     const SizedBox(
  //                       height: 10,
  //                     ),
  //                     ClipRRect(
  //                       borderRadius: BorderRadius.circular(10),
  //                       child: GestureDetector(
  //                         onTap: () {
  //                           Navigator.of(context).push(MaterialPageRoute(
  //                               builder: (_) => const parlordetailscreen(
  //                                     image: 'assets/images/image/3.png', name: null,
  //                                   )));
  //                         },
  //                         child: Image.asset(
  //                           'assets/images/image/3.png',
  //                           height: 120,
  //                           width: 250,
  //                           fit: BoxFit.fitWidth,
  //                         ),
  //                       ),
  //                     ),
  //                     const SizedBox(
  //                       height: 10,
  //                     ),
  //                     Row(
  //                       children: const [
  //                         Text(
  //                           'Hair style',
  //                           style: TextStyle(
  //                               fontFamily: 'font1',
  //                               color: AppStyles.black,
  //                               fontWeight: FontWeight.bold,
  //                               letterSpacing: 0.0,
  //                               fontSize: AppStyles.extraSmallTextSize),
  //                         ),
  //                         Spacer(),
  //                         Icon(
  //                           Icons.star,
  //                           color: AppStyles.secondaryColor,
  //                           size:
  //                               17.0, // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
  //                         ),
  //                         Text(
  //                           '5.2',
  //                           style: TextStyle(
  //                               fontFamily: 'font1',
  //                               color: AppStyles.secondaryColor,
  //                               fontWeight: FontWeight.bold,
  //                               letterSpacing: 0.0,
  //                               fontSize: AppStyles.extraSmallTextSize),
  //                         )
  //                       ],
  //                     ),
  //                     Row(
  //                       children: const [
  //                         Icon(
  //                           Icons.location_pin,
  //                           color: AppStyles.grey,
  //                           size:
  //                               17.0, // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
  //                         ),
  //                         Text(
  //                           'Location',
  //                           style: TextStyle(
  //                               fontFamily: 'font1',
  //                               color: AppStyles.grey,
  //                               letterSpacing: 0.0,
  //                               fontSize: AppStyles.extraSmallTextSize),
  //                         )
  //                       ],
  //                     )
  //                   ],
  //                 ),
  //               ),
  //             ),
  //             Container(
  //               width: 250,
  //               decoration: BoxDecoration(
  //                   color: AppStyles.white,
  //                   borderRadius: BorderRadius.circular(15),
  //                   boxShadow: const [
  //                     BoxShadow(
  //                       color: Colors.grey,
  //                       blurRadius: 4,
  //                     ),
  //                   ]),
  //               child: Padding(
  //                 padding: const EdgeInsets.only(left: 10, right: 10),
  //                 child: Column(
  //                   crossAxisAlignment: CrossAxisAlignment.start,
  //                   children: [
  //                     const SizedBox(
  //                       height: 10,
  //                     ),
  //                     ClipRRect(
  //                       borderRadius: BorderRadius.circular(10),
  //                       child: GestureDetector(
  //                         onTap: () {
  //                           Navigator.of(context).push(MaterialPageRoute(
  //                               builder: (_) => const parlordetailscreen(
  //                                     image: 'assets/images/image/1.png',
  //                                   )));
  //                         },
  //                         child: Image.asset(
  //                           'assets/images/image/1.png',
  //                           height: 120,
  //                           width: 280,
  //                           fit: BoxFit.fitWidth,
  //                         ),
  //                       ),
  //                     ),
  //                     const SizedBox(
  //                       height: 10,
  //                     ),
  //                     Row(
  //                       children: const [
  //                         Text(
  //                           'Hair style',
  //                           style: TextStyle(
  //                               fontFamily: 'font1',
  //                               color: AppStyles.black,
  //                               fontWeight: FontWeight.bold,
  //                               letterSpacing: 0.0,
  //                               fontSize: AppStyles.extraSmallTextSize),
  //                         ),
  //                         Spacer(),
  //                         Icon(
  //                           Icons.star,
  //                           color: AppStyles.secondaryColor,
  //                           size:
  //                               17.0, // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
  //                         ),
  //                         Text(
  //                           '5.2',
  //                           style: TextStyle(
  //                               fontFamily: 'font1',
  //                               color: AppStyles.secondaryColor,
  //                               fontWeight: FontWeight.bold,
  //                               letterSpacing: 0.0,
  //                               fontSize: AppStyles.extraSmallTextSize),
  //                         )
  //                       ],
  //                     ),
  //                     Row(
  //                       children: const [
  //                         Icon(
  //                           Icons.location_pin,
  //                           color: AppStyles.grey,
  //                           size:
  //                               17.0, // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
  //                         ),
  //                         Text(
  //                           'Location',
  //                           style: TextStyle(
  //                               fontFamily: 'font1',
  //                               color: AppStyles.grey,
  //                               letterSpacing: 0.0,
  //                               fontSize: AppStyles.extraSmallTextSize),
  //                         )
  //                       ],
  //                     )
  //                   ],
  //                 ),
  //               ),
  //             ),
  //             Container(
  //               width: 250,
  //               decoration: BoxDecoration(
  //                   color: AppStyles.white,
  //                   borderRadius: BorderRadius.circular(15),
  //                   boxShadow: const [
  //                     BoxShadow(
  //                       color: Colors.grey,
  //                       blurRadius: 4,
  //                     ),
  //                   ]),
  //               child: Padding(
  //                 padding: const EdgeInsets.only(left: 10, right: 10),
  //                 child: Column(
  //                   crossAxisAlignment: CrossAxisAlignment.start,
  //                   children: [
  //                     const SizedBox(
  //                       height: 10,
  //                     ),
  //                     ClipRRect(
  //                       borderRadius: BorderRadius.circular(10),
  //                       child: GestureDetector(
  //                         onTap: () {
  //                           Navigator.of(context).push(MaterialPageRoute(
  //                               builder: (_) => const parlordetailscreen(
  //                                     image: 'assets/images/image/4.png',
  //                                   )));
  //                         },
  //                         child: Image.asset(
  //                           'assets/images/image/4.png',
  //                           height: 120,
  //                           width: 250,
  //                           fit: BoxFit.fitWidth,
  //                         ),
  //                       ),
  //                     ),
  //                     const SizedBox(
  //                       height: 10,
  //                     ),
  //                     Row(
  //                       children: const [
  //                         Text(
  //                           'Hair style',
  //                           style: TextStyle(
  //                               fontFamily: 'font1',
  //                               color: AppStyles.black,
  //                               fontWeight: FontWeight.bold,
  //                               letterSpacing: 0.0,
  //                               fontSize: AppStyles.extraSmallTextSize),
  //                         ),
  //                         Spacer(),
  //                         Icon(
  //                           Icons.star,
  //                           color: AppStyles.secondaryColor,
  //                           size:
  //                               17.0, // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
  //                         ),
  //                         Text(
  //                           '5.2',
  //                           style: TextStyle(
  //                               fontFamily: 'font1',
  //                               color: AppStyles.secondaryColor,
  //                               fontWeight: FontWeight.bold,
  //                               letterSpacing: 0.0,
  //                               fontSize: AppStyles.extraSmallTextSize),
  //                         )
  //                       ],
  //                     ),
  //                     Row(
  //                       children: const [
  //                         Icon(
  //                           Icons.location_pin,
  //                           color: AppStyles.grey,
  //                           size:
  //                               17.0, // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
  //                         ),
  //                         Text(
  //                           'Location',
  //                           style: TextStyle(
  //                               fontFamily: 'font1',
  //                               color: AppStyles.grey,
  //                               letterSpacing: 0.0,
  //                               fontSize: AppStyles.extraSmallTextSize),
  //                         )
  //                       ],
  //                     )
  //                   ],
  //                 ),
  //               ),
  //             ),
  //           ],
  //         ),
  //       ),
  //       const SizedBox(
  //         height: 10,
  //       ),
  //       buildIndicator()
  //     ],
  //   );
  // }

  Widget buildIndicator() => AnimatedSmoothIndicator(
        activeIndex: activeIndex,
        count: 3,
        effect: CustomizableEffect(
            activeDotDecoration: DotDecoration(
              width: 13,
              height: 13,
              color: AppStyles.secondaryColor,
              borderRadius: BorderRadius.circular(20),
            ),
            dotDecoration: DotDecoration(
              width: 13,
              height: 13,
              color: AppStyles.grey,
              borderRadius: BorderRadius.circular(20),
            )),
      );
}
