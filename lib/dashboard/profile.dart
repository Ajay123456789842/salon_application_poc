import 'package:flutter/material.dart';
import 'package:salon_user/addcard/Addnewcard.dart';
import 'package:salon_user/apoinment/aporment.dart';
import 'package:salon_user/appstyle/app_styles.dart';
import 'package:salon_user/auth/HelpAndSuport.dart';
import 'package:salon_user/auth/SingIn.dart';
import 'package:salon_user/auth/change_password.dart';
import 'package:salon_user/chat/chat.dart';
import 'package:salon_user/coupen/my_coupen.dart';
import 'package:salon_user/dashboard/HomePage.dart';
import 'package:salon_user/dashboard/Nearyby.dart';
import 'package:salon_user/widget/BackWidget.dart';
class Profile extends StatefulWidget {
  const Profile({Key? key}) : super(key: key);
  @override
  State<Profile> createState() => _ProfileState();
}
class _ProfileState extends State<Profile> {
  final _selectedItemColor = AppStyles.white;
  final _unselectedItemColor = AppStyles.white;
  final _selectedBgColor = AppStyles.secondaryColor;
  final _unselectedBgColor = AppStyles.primaryMainColor;
  int _selectedIndex = 4;
  _onTap(){
    Navigator.of(context).push(MaterialPageRoute(builder: (_)=>_widgetOptions[_selectedIndex]));
  }
  final _widgetOptions =[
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
                style: TextStyle(fontSize: 12, color: _getItemColor(index))),
          ],
        ),
        // onTap: () => _onItemTapped(index),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar:BottomNavigationBar(
        onTap: (index){
          setState(() {
            _selectedIndex = index;
          });
          _onTap();
        },
        selectedFontSize: 0,
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
              icon: _buildIcon(Icons.home, 'Home', 0),
              label: ''
          ),
          BottomNavigationBarItem(
              icon: _buildIcon(Icons.location_on, 'location', 1),
              label: ''
          ),
          BottomNavigationBarItem(
              icon: _buildIcon(Icons.apps_outlined, 'Appointment', 2),
              label: ''
          ),
          BottomNavigationBarItem(
              icon: _buildIcon(Icons.wechat_rounded, 'Message', 3),
              label: ''
          ),
          BottomNavigationBarItem(
              icon: _buildIcon(Icons.person, 'Profile',4),
              label: ''

          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: _selectedItemColor,
        unselectedItemColor: _unselectedItemColor,
      ),
      backgroundColor: AppStyles.white,
      body:SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child:  Column(
          children: [
            Stack(
              children: [
                Container(
                    color: AppStyles.primaryMainColor,
                    height: 200,
                    child: Column(
                      children: const [
                        SizedBox(height: 70,),
                        BackWidget(),
                      ],
                    )
                ),
                Container(

                  width: MediaQuery.of(context).size.width,
                  transform:Matrix4.translationValues(0,150,1),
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
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const SizedBox(height: 20,),
                        _profile(context),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Container(
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
              transform:Matrix4.translationValues(0,150,1),
              decoration: const BoxDecoration(
                  color: AppStyles.transpergrey,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(40),
                    topRight:Radius.circular(40) ,
                  )
              ),
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20,),
                    _profiletoll(context),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget _profile(BuildContext context){
    return Column(
      children: [
          const Text('Profile',
            style:  TextStyle(
                color: AppStyles.secondaryColor,
                letterSpacing: 0.0,
                fontWeight: FontWeight.bold,
                fontSize: 30),
          ),
        const SizedBox(height:15,),
        const CircleAvatar(
          radius: 50,
          backgroundColor: AppStyles.grey,
          child: CircleAvatar(
            radius: 49,
            backgroundColor: AppStyles.white,
            backgroundImage: AssetImage('assets/images/salon/i 4.png',
            ),
          ),
        ),
        const SizedBox(height:10,),
        const Text('Isabelle wilson',
          style:  TextStyle(
              color: AppStyles.primaryMainColor,
              letterSpacing: 0.0,
              fontWeight: FontWeight.bold,
              fontSize: AppStyles.smallTextSize),
        ),
        const Text('Spa & Skin Treatment',
          style:  TextStyle(
              color: AppStyles.grey,
              letterSpacing: 0.0,
              fontWeight: FontWeight.bold,
              fontSize: AppStyles.smallTextSize),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(
              Icons.star,
              color: AppStyles.secondaryColor,
              size: 20.0,
              // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
            ),
            Icon(
              Icons.star,
              color: AppStyles.secondaryColor,
              size:
              20.0, // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
            ),
            Icon(
              Icons.star,
              color: AppStyles.secondaryColor,
              size:
              20.0, // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
            ),
            Icon(
              Icons.star,
              color: AppStyles.secondaryColor,
              size:
              20.0, // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
            ),
            Icon(
              Icons.star,
              color: AppStyles.secondaryColor,
              size:
              20.0, // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
            ),
            SizedBox(
              width: 10,
            ),
            Text(
              "5(120)",
              style: TextStyle(
                  fontFamily: 'font1',
                  color: AppStyles.grey,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.0,
                  fontSize:AppStyles.extraSmallTextSize),
            ),
          ],
        ),
      ],
    );
  }
  Widget _profiletoll(BuildContext context){
    return Column(
      children: [
          SizedBox(
            height:60,
            child: Row(
              children: [
                const CircleAvatar(
                  radius:22,
                  backgroundColor: AppStyles.secondaryColor,
                  child: CircleAvatar(
                    radius:13,
                    backgroundColor: AppStyles.secondaryColor,
                    backgroundImage: AssetImage('assets/images/icon/setting.png',
                    ),
                  ),
                ),
                const SizedBox(width: 10,),
                const Text('Settings',
                  style: TextStyle(
                      fontFamily: 'font1',
                      color: AppStyles.primaryMainColor,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.0,
                      fontSize:AppStyles.smallTextSize),
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: Image.asset('assets/images/icon/right_arrow.png',
                  height:20,
                  ),
                ),
              ],
            ),
          ),
        SizedBox(
          height:60,
          child: Row(
            children: [
              const CircleAvatar(
                radius:22,
                backgroundColor: AppStyles.secondaryColor,
                child: CircleAvatar(
                  radius:13,
                  backgroundColor: AppStyles.secondaryColor,
                  backgroundImage: AssetImage('assets/images/icon/scissors.png',
                  ),
                ),
              ),
              const SizedBox(width: 10,),
              const Text('My Services',
                style: TextStyle(
                    fontFamily: 'font1',
                    color: AppStyles.primaryMainColor,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.0,
                    fontSize:AppStyles.smallTextSize),
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.only(right: 10),
                child: Image.asset('assets/images/icon/right_arrow.png',
                  height:20,
                ),
              ),
            ],
          ),
        ),
        InkWell(
          onTap: (){
            Navigator.of(context).push(MaterialPageRoute(builder: (_)=>const mycoupen()));
          },
          child: SizedBox(
            height:60,
            child: Row(
              children: [
                const CircleAvatar(
                  radius:22,
                  backgroundColor: AppStyles.secondaryColor,
                  child: CircleAvatar(
                    radius:13,
                    backgroundColor: AppStyles.secondaryColor,
                    backgroundImage: AssetImage('assets/images/icon/coupon.png',
                    ),
                  ),
                ),
                const SizedBox(width: 10,),
                const Text('My Coupon',
                  style: TextStyle(
                      fontFamily: 'font1',
                      color: AppStyles.primaryMainColor,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.0,
                      fontSize:AppStyles.smallTextSize),
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: Image.asset('assets/images/icon/right_arrow.png',
                    height:20,
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(
          height:60,
          child: Row(
            children: [
              const CircleAvatar(
                radius:22,
                backgroundColor: AppStyles.secondaryColor,
                child: CircleAvatar(
                  radius:13,
                  backgroundColor: AppStyles.secondaryColor,
                  backgroundImage: AssetImage('assets/images/icon/user.png',
                  ),
                ),
              ),
              const SizedBox(width: 10,),
              const Text('Support Request',
                style: TextStyle(
                    fontFamily: 'font1',
                    color: AppStyles.primaryMainColor,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.0,
                    fontSize:AppStyles.smallTextSize),
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.only(right: 10),
                child: Image.asset('assets/images/icon/right_arrow.png',
                  height:20,
                ),
              ),
            ],
          ),
        ),

        InkWell(
          onTap: (){
            Navigator.of(context).push(MaterialPageRoute(builder: (_)=>const Addcard()));
          },
          child: SizedBox(
            height:60,
            child: Row(
              children: [
                const CircleAvatar(
                  radius:22,
                  backgroundColor: AppStyles.secondaryColor,
                  child: CircleAvatar(
                    radius:13,
                    backgroundColor: AppStyles.secondaryColor,
                    backgroundImage: AssetImage('assets/images/icon/payment.png',
                    ),
                  ),
                ),
                const SizedBox(width: 10,),
                const Text('Add Payment Method',
                  style: TextStyle(
                      fontFamily: 'font1',
                      color: AppStyles.primaryMainColor,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.0,
                      fontSize:AppStyles.smallTextSize),
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: Image.asset('assets/images/icon/right_arrow.png',
                    height:20,
                  ),
                ),
              ],
            ),
          ),
        ),
        InkWell(
          onTap: (){
            Navigator.of(context).push(MaterialPageRoute(builder: (_)=>const changePassword()));
          },
          child: SizedBox(
            height:60,
            child: Row(
              children: [
                const CircleAvatar(
                  radius:22,
                  backgroundColor: AppStyles.secondaryColor,
                  child: CircleAvatar(
                    radius:13,
                    backgroundColor: AppStyles.secondaryColor,
                    backgroundImage: AssetImage('assets/images/icon/padlock.png',
                    ),
                  ),
                ),
                const SizedBox(width: 10,),
                const Text('Change Password',
                  style: TextStyle(
                      fontFamily: 'font1',
                      color: AppStyles.primaryMainColor,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.0,
                      fontSize:AppStyles.smallTextSize),
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: Image.asset('assets/images/icon/right_arrow.png',
                    height:20,
                  ),
                ),
              ],
            ),
          ),
        ),
        InkWell(
          onTap: (){
            Navigator.of(context).push(MaterialPageRoute(builder: (context)=>const HelpAndSoport()));
          },
          child: SizedBox(
            height:60,
            child: Row(
              children: [
                const CircleAvatar(
                  radius:22,
                  backgroundColor: AppStyles.secondaryColor,
                  child: CircleAvatar(
                    radius:13,
                    backgroundColor: AppStyles.secondaryColor,
                    backgroundImage: AssetImage('assets/images/icon/setting.png',
                    ),
                  ),
                ),
                const SizedBox(width: 10,),
                const Text('Help & Support',
                  style: TextStyle(
                      fontFamily: 'font1',
                      color: AppStyles.primaryMainColor,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.0,
                      fontSize:AppStyles.smallTextSize),
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: Image.asset('assets/images/icon/right_arrow.png',
                    height:20,
                  ),
                ),
              ],
            ),
          ),
        ),
        InkWell(
          onTap: (){
            Navigator.of(context).push(MaterialPageRoute(builder: (context)=>const Singin()));
          },
          child: SizedBox(
            height:60,
            child: Row(
              children: [
                const CircleAvatar(
                  radius:22,
                  backgroundColor: AppStyles.secondaryColor,
                  child: CircleAvatar(
                    radius:13,
                    backgroundColor: AppStyles.secondaryColor,
                    backgroundImage: AssetImage('assets/images/icon/logout.png',
                    ),
                  ),
                ),
                const SizedBox(width: 10,),
                const Text('Sign Out',
                  style: TextStyle(
                      fontFamily: 'font1',
                      color: AppStyles.primaryMainColor,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.0,
                      fontSize:AppStyles.smallTextSize),
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: Image.asset('assets/images/icon/right_arrow.png',
                    height:20,
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height:50,),
      ],
    );
  }
}
