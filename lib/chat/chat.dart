import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:salon_user/apoinment/aporment.dart';
import 'package:salon_user/appstyle/app_styles.dart';
import 'package:salon_user/dashboard/HomePage.dart';
import 'package:salon_user/dashboard/Nearyby.dart';
import 'package:salon_user/dashboard/profile.dart';
import 'package:salon_user/widget/BackWidget.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({Key? key}) : super(key: key);

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _selectedItemColor = AppStyles.white;
  final _unselectedItemColor = AppStyles.white;
  final _selectedBgColor = AppStyles.secondaryColor;
  final _unselectedBgColor = AppStyles.primaryMainColor;
  int _selectedIndex = 3;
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
  // void _onItemTapped(int index) {
  //   setState(() {
  //     _selectedIndex = index;
  //   }
  //   );
  // }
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
  // List<ChateMessage> chatts = [
  //   const ChateMessage(id: 1, message: 'hello sir we accept your request for your services', messageType: 'Sender'),
  //   const ChateMessage(id: 2, message: 'Thanks you', messageType: 'receiver'),
  //   const ChateMessage(id: 3, message: 'hello sir we accept your request for your services', messageType: 'Sender'),
  //   const ChateMessage(id: 4, message: 'Thanks you', messageType: 'receiver'),
  // ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        bottomSheet: Padding(
          padding: const EdgeInsets.only(
            left: 15,
            right: 15,
            bottom: 20,
          ),
          child: Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 60,
                  width: MediaQuery.of(context).size.width,
                  child: TextFormField(
                    decoration: InputDecoration(
                      border: const OutlineInputBorder(),
                      hintText: " Type Message",
                      suffixIcon: Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: IconButton(
                          icon: const Icon(
                            Icons.send,
                            color: AppStyles.secondaryColor,
                            size: 30,
                          ),
                          onPressed: () {},
                        ),
                      ),
                      hintStyle: GoogleFonts.montserrat(
                        textStyle: const TextStyle(
                            color: Colors.grey,
                            letterSpacing: 0.0,
                            fontFamily: 'font1',
                            fontSize: AppStyles.extraSmallTextSize),
                      ),
                      contentPadding: const EdgeInsets.all(18),
                      enabledBorder: const OutlineInputBorder(
                        borderSide: BorderSide(
                          color: AppStyles.primaryMainColor,
                          width: 1.0,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5.0),
                        borderSide: const BorderSide(
                            color: AppStyles.primaryMainColor, width: 1.0),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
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
                icon: _buildIcon(Icons.apps_outlined, 'Appointment', 2),
                label: ''),
            BottomNavigationBarItem(
                icon: _buildIcon(Icons.wechat_rounded, 'Message', 3),
                label: ''),
            BottomNavigationBarItem(
                icon: _buildIcon(Icons.person, 'Profile', 4), label: ''),
          ],
          currentIndex: _selectedIndex,
          selectedItemColor: _selectedItemColor,
          unselectedItemColor: _unselectedItemColor,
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
                    child: Column(
                      children: const [
                        SizedBox(
                          height: 70,
                        ),
                        BackWidget(),
                      ],
                    ),
                  ),
                ],
              ),
              Container(
                height: MediaQuery.of(context).size.height,
                width: MediaQuery.of(context).size.width,
                decoration: const BoxDecoration(
                    color: AppStyles.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(40),
                      topRight: Radius.circular(40),
                    )),
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Column(
                    children: [
                      const SizedBox(
                        height: 20,
                      ),
                      Image.asset(
                        'assets/images/chat/round frame.png',
                        height: 130,
                        width: 130,
                        fit: BoxFit.cover,
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      const Text(
                        'Rosina kekasur',
                        style: TextStyle(
                            color: AppStyles.primaryMainColor,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.bold,
                            fontSize: AppStyles.smallTextSize),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                     /* const Text(
                        'Doctor',
                        style: TextStyle(
                            color: AppStyles.grey,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.bold,
                            fontSize: AppStyles.smallTextSize),
                      ),*/
                      const SizedBox(
                        height:20,
                      ),
                      // _messageSpace(),
                      _msgChat(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ));
  }

  Widget _msgChat() {
    return Column(
      children: [
        const Center(child:  Text('Monday . 8.37 pm')),
        const SizedBox(
          height: 10,
        ),
        Align(
          alignment: Alignment.topLeft,
          child: Container(
            height: 90,
            width: 300,
            decoration: const BoxDecoration(
              color: Color(0xFFF0F0F9),
              borderRadius: BorderRadius.only(
                bottomRight: Radius.circular(15),
                bottomLeft: Radius.circular(15),
                topRight: Radius.circular(15),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 20, right: 20,top: 5),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  SizedBox(
                    height: 10,
                  ),

                  Text(
                    'hello Respected Sir For Requesting Your Confirmation number is BB128',
                    style: TextStyle(
                        color: AppStyles.black,
                        letterSpacing: 0.0,
                        fontSize: AppStyles.smallTextSize),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(
          height: 10,
        ),
        Align(
          alignment: Alignment.topRight,
          child: Container(
            height: 50,
            width: 200,
            decoration: const BoxDecoration(
              color: Color(0xFFFEEEE7),
              borderRadius: BorderRadius.only(
                bottomRight: Radius.circular(15),
                bottomLeft: Radius.circular(15),
                topLeft: Radius.circular(15),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 20, right: 20,top: 5),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children:  const [
                  SizedBox(
                    height: 10,
                  ),
                  Align(
                    alignment:Alignment.topRight,
                    child: Text(
                      'Ok Done',
                      style: TextStyle(
                          color: AppStyles.black,
                          letterSpacing: 0.0,
                          fontSize: AppStyles.smallTextSize),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(
          height: 10,
        ),
        const Center(child:  Text('Friday . 5.00 pm')),
        const SizedBox(
          height: 10,
        ),
        Align(
          alignment: Alignment.topLeft,
          child: Container(
            height: 130,
            width: 300,
            decoration: const BoxDecoration(
              color: Color(0xFFF0F0F9),
              borderRadius: BorderRadius.only(
                bottomRight: Radius.circular(15),
                bottomLeft: Radius.circular(15),
                topRight: Radius.circular(15),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 20, right: 20,top: 5),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  SizedBox(
                    height: 10,
                  ),
                  Text(
                    'REMINDER:Dear Liam, this is a reminder from Da silva at Smart Salon about your appointment on 30/12/2022 at 8.00pm for a hair treatment',
                    style: TextStyle(
                        color: AppStyles.black,
                        letterSpacing: 0.0,
                        fontSize: AppStyles.smallTextSize),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(
          height: 10,
        ),
        Align(
          alignment: Alignment.topRight,
          child: Container(
            height: 50,
            width: 200,
            decoration: const BoxDecoration(
              color: Color(0xFFFEEEE7),
              borderRadius: BorderRadius.only(
                bottomRight: Radius.circular(15),
                bottomLeft: Radius.circular(15),
                topLeft: Radius.circular(15),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 20, right: 20,top: 5),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  SizedBox(
                    height: 10,
                  ),
                  Align(
                    alignment:Alignment.topRight,
                    child: Text(
                      'Thank You!',
                      style: TextStyle(
                          color: AppStyles.black,
                          letterSpacing: 0.0,
                          fontSize: AppStyles.smallTextSize),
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
}
