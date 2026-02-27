import 'package:flutter/material.dart';
import 'package:salon_user/appstyle/app_styles.dart';
import 'package:salon_user/barber/barber_detail_screen.dart';
import 'package:salon_user/data/all_list.dart';

class chosesalon extends StatefulWidget {
  const chosesalon({Key? key}) : super(key: key);

  @override
  State<chosesalon> createState() => _chosesalonState();
}

class _chosesalonState extends State<chosesalon> {
  @override
  Widget build(BuildContext context) {
      return Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: const [
              Padding(
                padding: EdgeInsets.only(left: 10.0),
                child: Text('Choose Your Expert',
                  style:  TextStyle(
                      fontFamily: 'font1',
                      color: AppStyles.black,
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.bold,
                      fontSize: 20),
                ),
              ),
              Spacer(),
              Text('See All',
                style:  TextStyle(
                    fontFamily: 'font1',
                    color: AppStyles.secondaryColor,
                    letterSpacing: 0.0,
                    fontSize: 15),
              ),
            ],
          ),
          _SalonList(context),
        ],

      );
    }
  Widget _SalonList(BuildContext context){
    return Column(
      children: [
        SizedBox(
          height: 180,
          width: MediaQuery.of(context).size.width,
          child: ListView.builder(
            itemCount: BarberList.Barberr.length,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              Barber barber = BarberList.Barberr[index];
              return GestureDetector(
                child: SizedBox(
                  height: 120,
                  width:150,
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10.0),
                        child: Stack(
                          children: [
                            Image.asset('assets/images/intro/2.png',
                              height: 180,
                              width: 150,
                              fit: BoxFit.cover,
                            ),
                            Column(
                              children: [
                                const SizedBox(height: 25,),
                                Center(
                                  child: Image.asset(
                                    barber.image,
                                    height: 155,
                                    width: 350,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ],
                            ),
                            Positioned(
                              top: 25,
                              left:98,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children:  [
                                  const Icon(Icons.star,color: AppStyles.secondaryColor,size: 15,),
                                  Text( barber.rating,
                                    style:  const TextStyle(
                                        fontFamily: 'font1',
                                        color: AppStyles.secondaryColor,
                                        letterSpacing: 0.0,
                                        fontSize:12),
                                  )
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                onTap: () {
                  Navigator.of(context).push(MaterialPageRoute(
                    builder: (context) => BarberDetailScreen(
                      image: barber.image,
                      name: barber.name,
                      specialist: barber.specialist,
                      rating: barber.rating,
                      reviews: barber.reviews,
                      address: barber.adddress,
                    ),
                  ));
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
