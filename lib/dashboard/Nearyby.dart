import 'package:flutter/material.dart';
import 'package:salon_user/apoinment/aporment.dart';
import 'package:salon_user/appstyle/app_styles.dart';
import 'package:salon_user/chat/chat.dart';
import 'package:salon_user/dashboard/HomePage.dart';
import 'package:salon_user/dashboard/profile.dart';

class Nearby extends StatefulWidget {
  const Nearby({Key? key}) : super(key: key);
  @override
  State<Nearby> createState() => _NearbyState();
}

class _NearbyState extends State<Nearby> {
  final _selectedItemColor = AppStyles.white;
  final _unselectedItemColor = AppStyles.white;
  final _selectedBgColor = AppStyles.secondaryColor;
  final _unselectedBgColor = AppStyles.primaryMainColor;
  int _selectedIndex = 1;
  _onTap() {
    Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => _widgetOptions[_selectedIndex]));
  }

  final _widgetOptions = [
    const MyHomePage(),
    const Nearby(),
    const Apoiment(),
    const ChatScreen(),
    const Profile(),
  ];
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  Color _getBgColor(int index) =>
      _selectedIndex == index ? _selectedBgColor : _unselectedBgColor;
  Color _getItemColor(int index) =>
      _selectedIndex == index ? _selectedItemColor : _unselectedItemColor;
  Widget _buildIcon(IconData iconData, String text, int index) => Container(
        color: AppStyles.primaryMainColor,
        width: double.infinity,
        height: kBottomNavigationBarHeight,
        child: Material(
          color: _getBgColor(index),
          child: InkWell(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Icon(iconData),
                Text(text,
                    style:
                        TextStyle(fontSize: 12, color: _getItemColor(index))),
              ],
            ),
            // onTap: () => _onItemTapped(index),
          ),
        ),
      );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppStyles.primaryMainColor,
      bottomNavigationBar: BottomNavigationBar(
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
          _onTap();
        },
        selectedFontSize: 0,
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
              icon: _buildIcon(Icons.home, 'Home', 0), label: ''),
          BottomNavigationBarItem(
              icon: _buildIcon(Icons.location_on, 'location', 1), label: ''),
          BottomNavigationBarItem(
              icon: _buildIcon(Icons.apps_outlined, 'Appointment', 2), label: ''),
          BottomNavigationBarItem(
              icon: _buildIcon(Icons.wechat_rounded, 'Message', 3), label: ''),
          BottomNavigationBarItem(
              icon: _buildIcon(Icons.person, 'Profile', 4), label: ''),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: _selectedItemColor,
        unselectedItemColor: _unselectedItemColor,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Container(
                  color: AppStyles.primaryMainColor,
                  height: 150,
                  //child: const BackWidget(),
                  //height: MediaQuery.of(context).size.height,
                ),
              ],
            ),
            Container(
              width: MediaQuery.of(context).size.width,
              decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(40),
                    topRight: Radius.circular(40),
                  )),
              child: Column(
                children: [
                  Stack(
                    children: [
                      _bgImage(context),
                      _cardView(context),
                      _bottom(context),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _cardView(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 10, right: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(
                  height: 370,
                ),
                Container(
                    height: 100,
                    width: 330,
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                      color: AppStyles.transperblue,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(left: 10, right: 10),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius:
                                const BorderRadius.all(Radius.circular(10)),
                            child: Image.asset(
                              'assets/images/image/2.png',
                              height: 90,
                              width: 100,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(
                                height: 10,
                              ),
                              const Text(
                                'King Spa Pro',
                                style: TextStyle(
                                    fontFamily: 'font1',
                                    color: AppStyles.primaryMainColor,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 0.0,
                                    fontSize: 17),
                              ),
                              const Text(
                                'Happy with life Beauty',
                                style: TextStyle(
                                    fontFamily: 'font1',
                                    color: AppStyles.grey,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 0.0,
                                    fontSize: 13),
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              Row(
                                children: const [
                                  Text(
                                    '4.5',
                                    style: TextStyle(
                                        fontFamily: 'font1',
                                        fontWeight: FontWeight.bold,
                                        color: AppStyles.grey,
                                        letterSpacing: 0.0,
                                        fontSize: 13),
                                  ),
                                  Icon(
                                    Icons.star,
                                    size: 15,
                                    color: AppStyles.secondaryColor,
                                  ),
                                  Icon(
                                    Icons.star,
                                    size: 15,
                                    color: AppStyles.secondaryColor,
                                  ),
                                  Icon(
                                    Icons.star,
                                    size: 15,
                                    color: AppStyles.secondaryColor,
                                  ),
                                  Icon(
                                    Icons.star,
                                    size: 15,
                                    color: AppStyles.secondaryColor,
                                  ),
                                  Icon(
                                    Icons.star,
                                    size: 15,
                                    color: AppStyles.grey,
                                  ),
                                  SizedBox(
                                    width: 10,
                                  ),
                                  Text(
                                    '10KM',
                                    style: TextStyle(
                                        fontFamily: 'font1',
                                        fontWeight: FontWeight.bold,
                                        color: AppStyles.grey,
                                        letterSpacing: 0.0,
                                        fontSize: 13),
                                  ),
                                ],
                              )
                            ],
                          )
                        ],
                      ),
                    )),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 10, right: 10),
            child: Column(
              children: [
                const SizedBox(
                  height: 370,
                ),
                Container(
                    height: 100,
                    width: 330,
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                      color: AppStyles.transperblue,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(left: 10, right: 10),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius:
                                const BorderRadius.all(Radius.circular(10)),
                            child: Image.asset(
                              'assets/images/image/3.png',
                              height: 90,
                              width: 100,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(
                                height: 10,
                              ),
                              const Text(
                                'Women World Beauty',
                                style: TextStyle(
                                    fontFamily: 'font1',
                                    color: AppStyles.primaryMainColor,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 0.0,
                                    fontSize: 17),
                              ),
                              const Text(
                                'life is beauty of leady',
                                style: TextStyle(
                                    fontFamily: 'font1',
                                    color: AppStyles.grey,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 0.0,
                                    fontSize: 13),
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              Row(
                                children: const [
                                  Text(
                                    '4.3',
                                    style: TextStyle(
                                        fontFamily: 'font1',
                                        fontWeight: FontWeight.bold,
                                        color: AppStyles.grey,
                                        letterSpacing: 0.0,
                                        fontSize: 13),
                                  ),
                                  Icon(
                                    Icons.star,
                                    size: 15,
                                    color: AppStyles.secondaryColor,
                                  ),
                                  Icon(
                                    Icons.star,
                                    size: 15,
                                    color: AppStyles.secondaryColor,
                                  ),
                                  Icon(
                                    Icons.star,
                                    size: 15,
                                    color: AppStyles.secondaryColor,
                                  ),
                                  Icon(
                                    Icons.star,
                                    size: 15,
                                    color: AppStyles.secondaryColor,
                                  ),
                                  Icon(
                                    Icons.star,
                                    size: 15,
                                    color: AppStyles.secondaryColor,
                                  ),
                                  SizedBox(
                                    width: 10,
                                  ),
                                  Text(
                                    '6KM',
                                    style: TextStyle(
                                        fontFamily: 'font1',
                                        fontWeight: FontWeight.bold,
                                        color: AppStyles.grey,
                                        letterSpacing: 0.0,
                                        fontSize: 13),
                                  ),
                                ],
                              )
                            ],
                          )
                        ],
                      ),
                    )),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _bgImage(BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(40), topRight: Radius.circular(40)),
          child: Image.asset(
            'assets/images/map/img.png',
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            fit: BoxFit.cover,
          ),
        ),
      ],
    );
  }

  Widget _bottom(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 20, right: 20),
          child: Container(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            transform: Matrix4.translationValues(0, 500, 1),
            decoration: const BoxDecoration(
                color: AppStyles.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                )),
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(
                    height: 20,
                  ),
                  _bottomlocation(context),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _bottomlocation(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          children: const [
            Icon(
              Icons.location_pin,
              size: 30,
              color: AppStyles.grey,
            ),
            Text('123, Main Street Anytown, USA',
                style: TextStyle(
                    fontFamily: 'font1',
                    color: AppStyles.black,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.0,
                    fontSize: 17))
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        TextFormField(
          cursorColor: AppStyles.white,
          decoration: InputDecoration(
            fillColor: AppStyles.white,
            border: const OutlineInputBorder(),
            filled: true,
            hintText: "Find a Smart Salon",
            hintStyle: const TextStyle(
                fontFamily: 'font1',
                color: AppStyles.grey,
                letterSpacing: 0.0,
                fontSize: 15),
            prefixIcon: const Icon(
              Icons.search,
              color: AppStyles.grey,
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
                  color: AppStyles.transperblue.withOpacity(0.7), width: 2.0),
            ),
          ),
          autofocus: false,
        ),
      ],
    );
  }
}
