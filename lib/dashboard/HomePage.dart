import 'package:flutter/material.dart';
import 'package:salon_user/apoinment/aporment.dart';
import 'package:salon_user/appstyle/app_styles.dart';
import 'package:salon_user/chat/chat.dart';
import 'package:salon_user/dashboard/Nearyby.dart';
import 'package:salon_user/dashboard/profile.dart';
import 'package:salon_user/dashboard/widget/app_service.dart';
import 'package:salon_user/dashboard/widget/chosesalon.dart';
import 'package:salon_user/dashboard/widget/home_slider.dart';
import 'package:salon_user/search/search_screen.dart';
import 'package:salon_user/widget/BackWidget.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({Key? key}) : super(key: key);
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final _selectedItemColor = AppStyles.white;
  final _unselectedItemColor = AppStyles.white;
  final _selectedBgColor = AppStyles.secondaryColor;
  final _unselectedBgColor = AppStyles.primaryMainColor;

  int _selectedIndex = 0;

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
      // floatingActionButton:  _widgetOptions.elementAt(_selectedIndex),,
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
              icon: _buildIcon(Icons.location_on, 'Location', 1), label: ''),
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
          scrollDirection: Axis.vertical,
          child: Column(
            children: [
              Stack(
                children: [
                  SizedBox(
                    height: 300,
                    width: MediaQuery.of(context).size.width,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const SizedBox(
                          height: 50,
                        ),
                        Flexible(
                          child: Padding(
                            padding: const EdgeInsets.only(left: 15),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  color: AppStyles.primaryMainColor,
                                  child: ClipRRect(
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(10)),
                                    child: Image.asset(
                                      'assets/images/salon/i 4.png',
                                      height: 50,
                                      width: 40,
                                      fit: BoxFit.fitHeight,
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  width: 8,
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  // mainAxisAlignment: MainAxisAlignment.start,
                                  children: const [
                                    SizedBox(
                                      height: 20,
                                    ),
                                    Text(
                                      'Hii',
                                      style: TextStyle(
                                          fontFamily: 'font1',
                                          color: AppStyles.white,
                                          letterSpacing: 0.0,
                                          fontSize: 13),
                                    ),
                                    Text(
                                      'Isabelle wilson',
                                      style: TextStyle(
                                          fontFamily: 'font1',
                                          color: AppStyles.white,
                                          letterSpacing: 0.0,
                                          fontSize: 13),
                                    ),
                                  ],
                                ),
                                const Spacer(),
                                const BackWidget(),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 15, right: 15),
                          child: Column(
                            children: [
                              const SizedBox(
                                height: 20,
                              ),
                              TextFormField(
                                style: const TextStyle(color: AppStyles.white),
                                cursorColor: AppStyles.white,
                                decoration: InputDecoration(
                                  border: const OutlineInputBorder(),
                                  filled: true,
                                  hintText:
                                      "Search for location or salon name..",
                                  hintStyle: const TextStyle(
                                      fontFamily: 'font1',
                                      color: AppStyles.white,
                                      letterSpacing: 0.0,
                                      fontSize: 15),
                                  prefixIcon: GestureDetector(
                                    onTap: () {
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  const Search()));
                                    },
                                    child: const Icon(
                                      Icons.search,
                                      color: AppStyles.white,
                                    ),
                                  ),
                                  contentPadding: const EdgeInsets.all(10),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(30.0),
                                    borderSide: BorderSide(
                                      color: AppStyles.transperblue
                                          .withOpacity(0.7),
                                      width: 0.0,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(30.0),
                                    borderSide: BorderSide(
                                        color: AppStyles.transperblue
                                            .withOpacity(0.7),
                                        width: 0.0),
                                  ),
                                ),
                                autofocus: false,
                              ),
                              const SizedBox(
                                height: 30,
                              ),
                              const AppServiceHome(),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 20,
              ),
              Container(
                width: MediaQuery.of(context).size.width,
                // transform:Matrix4.translationValues(0,80,1),
                decoration: const BoxDecoration(
                    color: AppStyles.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(40),
                      topRight: Radius.circular(40),
                    )),
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      SizedBox(
                        height: 10,
                      ),
                      HomeSlider(),
                      SizedBox(
                        height: 20,
                      ),
                      chosesalon(),
                      SizedBox(
                        height: 10,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          )),
    );
  }
}
