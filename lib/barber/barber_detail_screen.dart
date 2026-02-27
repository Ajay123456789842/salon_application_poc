import 'package:flutter/material.dart';
import 'package:salon_user/apoinment/aporment.dart';
import 'package:salon_user/appstyle/app_styles.dart';
import 'package:salon_user/widget/BackWidget.dart';

class BarberDetailScreen extends StatefulWidget {
  final String image, name, specialist, rating, reviews, address;
  const BarberDetailScreen(
      {Key? key,
      required this.image,
      required this.name,
      required this.specialist,
      required this.rating,
      required this.reviews,
      required this.address})
      : super(key: key);
  @override
  State<BarberDetailScreen> createState() => _BarberDetailScreenState();
}

class _BarberDetailScreenState extends State<BarberDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppStyles.white,
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          children: [
            Stack(
              children: [
                Container(
                    color: AppStyles.primaryMainColor,
                    height: 390,
                    child: Column(
                      children: const [
                        SizedBox(
                          height: 70,
                        ),
                        BackWidget(),
                      ],
                    )),
                Container(
                  width: MediaQuery.of(context).size.width,
                  transform: Matrix4.translationValues(0, 150, 1),
                  decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(40),
                        topRight: Radius.circular(40),
                      )),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const SizedBox(
                        height: 20,
                      ),
                      salonExport(context),
                      const SizedBox(
                        height: 20,
                      ),
                      salonExportImage(context),
                    ],
                  ),
                ),
              ],
            ),
            Container(
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
              // transform: Matrix4.translationValues(0, 180, 1),
              decoration: const BoxDecoration(
                  color: AppStyles.transpergrey,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  )),
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(
                      height: 20,
                    ),
                    salonExportDetail(context),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget salonExport(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: const [
        Text(
          'Salon Expert',
          style: TextStyle(
              fontFamily: 'font1',
              color: AppStyles.secondaryColor,
              fontWeight: FontWeight.bold,
              fontSize: AppStyles.fullTextSize),
        ),
      ],
    );
  }

  Widget salonExportImage(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 10, right: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Stack(
            children: [
              Image.asset(
                'assets/images/intro/2.png',
                height: 150,
                width: 160,
                fit: BoxFit.fitWidth,
              ),
              const SizedBox(
                  // height: 10,
                  ),
              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Image.asset(
                  widget.image,
                  height: 170,
                  width: 120,
                  fit: BoxFit.cover,
                ),
              )
            ],
          ),
          const SizedBox(
            width: 10,
          ),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.name,
                  style: const TextStyle(
                      color: AppStyles.primaryMainColor,
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.bold,
                      fontSize: AppStyles.largeTextSize),
                ),
                const SizedBox(
                  height: 5,
                ),
                Text(
                  widget.specialist,
                  style: const TextStyle(
                      color: AppStyles.grey,
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.bold,
                      fontSize: AppStyles.extraSmallTextSize),
                ),
                const SizedBox(
                  height: 5,
                ),
                Align(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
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
                        height: 5,
                      ),
                      Text(
                        '${widget.rating}(120)',
                        style: const TextStyle(
                            fontFamily: 'font1',
                            color: AppStyles.grey,
                            letterSpacing: 0.0,
                            fontSize: AppStyles.extraSmallTextSize),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 5,
                ),
                InkWell(
                  onTap: () {
                     Navigator.of(context).push(MaterialPageRoute(builder: (_)=>const Apoiment()));
                  },
                  child: Container(
                    height: 40,
                    width: 90,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: AppStyles.secondaryColor,
                    ),
                    child: const Center(
                      child: Text(
                        'Book Now',
                        style: TextStyle(
                            color: AppStyles.white,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.0,
                            fontSize: 15),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget salonExportDetail(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'About',
          style: TextStyle(
              fontFamily: 'font1',
              color: AppStyles.primaryMainColor,
              letterSpacing: 0.0,
              fontWeight: FontWeight.bold,
              fontSize: AppStyles.extralargeTextSize),
        ),
        const SizedBox(
          height: 10,
        ),
        const Text(
          "A Smart Salon is a business that provides men and women with a variety of cosmetic treatments and services.Professional hair cutting and styling,cosmetics and  makeup",
          style: TextStyle(
              fontFamily: 'font1',
              color: AppStyles.grey,
              letterSpacing: 0.0,
              fontSize: AppStyles.extraSmallTextSize),
        ),
        const SizedBox(
          height: 10,
        ),
        const Text(
          'Opening Hours',
          style: TextStyle(
              fontFamily: 'font1',
              color: AppStyles.primaryMainColor,
              letterSpacing: 0.0,
              fontWeight: FontWeight.bold,
              fontSize: AppStyles.extralargeTextSize),
        ),
        const SizedBox(
          height: 10,
        ),
        Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Mon - Wed',
                  style: TextStyle(
                      color: AppStyles.grey,
                      letterSpacing: 0.0,
                      fontSize: AppStyles.extraSmallTextSize),
                ),
                SizedBox(
                  width: 22,
                ),
                Text(
                  '8:00 AM - 12:00 PM',
                  style: TextStyle(
                      color: AppStyles.grey,
                      letterSpacing: 0.0,
                      fontSize: AppStyles.extraSmallTextSize),
                ),
              ],
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Fri - Sat',
                  style: TextStyle(
                      color: AppStyles.grey,
                      letterSpacing: 0.0,
                      fontSize: AppStyles.extraSmallTextSize),
                ),
                SizedBox(
                  width: 40,
                ),
                Text(
                  '10:00 AM - 11:00 PM',
                  style: TextStyle(
                      color: AppStyles.grey,
                      letterSpacing: 0.0,
                      fontSize: AppStyles.extraSmallTextSize),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(
          height: 20,
        ),
        const Text(
          'Address',
          style: TextStyle(
              fontFamily: 'font1',
              color: AppStyles.primaryMainColor,
              letterSpacing: 0.0,
              fontWeight: FontWeight.bold,
              fontSize: AppStyles.extralargeTextSize),
        ),
        const SizedBox(
          height: 20,
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(
              Icons.location_on_sharp,
              color: AppStyles.primaryMainColor,
              size: 20,
            ),
            Flexible(
              child: Text(
                widget.address,
                style: const TextStyle(
                    fontFamily: 'font1',
                    color: AppStyles.grey,
                    letterSpacing: 0.0,
                    fontSize: AppStyles.extraSmallTextSize),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
