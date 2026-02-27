import 'package:flutter/material.dart';
import 'package:flutter_phone_direct_caller/flutter_phone_direct_caller.dart';
import 'package:salon_user/appstyle/app_styles.dart';
import 'package:salon_user/chat/chat.dart';
class ProfileImage extends StatefulWidget {
  const ProfileImage({Key? key}) : super(key: key);

  @override
  State<ProfileImage> createState() => _ProfileImageState();
}

class _ProfileImageState extends State<ProfileImage> {
  final mnumber = '+91 1234567890';
  @override
  Widget build(BuildContext context) {
      return Column(
        children: [

          const SizedBox(height: 10,),
          Padding(
            padding: const EdgeInsets.only(left: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Image.asset('assets/images/service/frame.png',
                  height: 180,
                  width: 170,
                  fit: BoxFit.fitWidth,
                ),
                const SizedBox(width: 5,),
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Evans thomas ',
                        style:  TextStyle(
                            color: AppStyles.primaryMainColor,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.bold,
                            fontSize: AppStyles.largeTextSize),
                      ),
                      const SizedBox(height: 10,),
                      const Text('Hair & Skin Specialist',
                        style:  TextStyle(
                            color: AppStyles.grey,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.bold,
                            fontSize: AppStyles.extraSmallTextSize),
                      ),
                      const SizedBox(height: 10,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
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
                            color: AppStyles.grey,
                            size:
                            20.0, // Announced in accessibility modes (e.g TalkBack/VoiceOver). This label does not show in the UI.
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          Text(
                            "4.9 (120)",
                            style: TextStyle(
                                fontFamily: 'font1',
                                color: AppStyles.grey,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 0.0,
                                fontSize:AppStyles.extraSmallTextSize),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            backgroundColor: AppStyles.secondaryColor,
                            radius: 17,
                            child: IconButton(
                              onPressed: () async {
                                await FlutterPhoneDirectCaller.callNumber(
                                    mnumber);
                              },
                              icon: const Icon(
                                Icons.phone,
                                size: 17,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          CircleAvatar(
                            backgroundColor:AppStyles.secondaryColor,
                            radius: 17,
                            child: IconButton(
                              onPressed: () {
                                Navigator.of(context).push(MaterialPageRoute(builder: (context)=>const ChatScreen()));
                              },
                              icon: const Icon(
                                Icons.chat,
                                size: 17,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          )
        ],
      );

  }
}
