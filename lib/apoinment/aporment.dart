import 'package:flutter/material.dart';
import 'package:salon_user/apoinment/apoinment_detaiil.dart';
import 'package:salon_user/apoinment/apoinmentwidget/apoinment_list_widget.dart';
import 'package:salon_user/apoinment/apoinmentwidget/aponment_widget.dart';
import 'package:salon_user/appstyle/app_styles.dart';
import 'package:salon_user/chat/chat.dart';
import 'package:salon_user/dashboard/HomePage.dart';
import 'package:salon_user/dashboard/Nearyby.dart';
import 'package:salon_user/dashboard/profile.dart';
import 'package:salon_user/widget/button_widget.dart';

enum SingingCharacter { children, women, man }

class Apoiment extends StatefulWidget {
  const Apoiment({Key? key}) : super(key: key);
  @override
  State<Apoiment> createState() => _ApoimentState();
}

class _ApoimentState extends State<Apoiment> {
  final controller = ScrollController();
  final _selectedItemColor = AppStyles.white;
  final _unselectedItemColor = AppStyles.white;
  final _selectedBgColor = AppStyles.secondaryColor;
  final _unselectedBgColor = AppStyles.primaryMainColor;
  int _selectedIndex = 2;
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
      //    floatingActionButton: Button(title: 'Gaurav', onClick: () {  },),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: _selectedItemColor,
        unselectedItemColor: _unselectedItemColor,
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
      ),
      backgroundColor: AppStyles.primaryMainColor,
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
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
                    const ApoinmentWidget(),
                    const ApoinmentListWidget(),
                    _NextButton(context),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _NextButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          Button(
              title: 'Next',
              onClick: () {
                Navigator.of(context).push(MaterialPageRoute(
                    builder: (context) => const Apoinmentdetaiil()));
              }),
          const SizedBox(
            height: 20,
          ),
        ],
      ),
    );
  }
}
