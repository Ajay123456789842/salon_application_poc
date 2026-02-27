import 'package:flutter/material.dart';
import 'package:salon_user/appstyle/app_styles.dart';
class ApoinmentListWidget extends StatefulWidget {
  const ApoinmentListWidget({Key? key}) : super(key: key);
  @override
  State<ApoinmentListWidget> createState() => _ApoinmentListWidgetState();
}
class _ApoinmentListWidgetState extends State<ApoinmentListWidget> {
  var items = ['Styles', 'Trending', 'Moderns', 'Casual'];
  String dropDownValue1 = 'Styles';
  String dropDownValue2 = 'Styles';
  String dropDownValue3 = 'Styles';
  String dropDownValue4 = 'Styles';
  @override
  Widget build(BuildContext context) {
      return Padding(
        padding: const EdgeInsets.only(left: 10,right: 10),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset('assets/images/image/2.png',
                      height: 100,
                      width: 100,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Flexible(
                    child: Container(
                      height: 60,
                      width: MediaQuery.of(context).size.width,
                      decoration: const BoxDecoration(
                        color: AppStyles.transperblue,
                        borderRadius: BorderRadius.only(
                            topRight: Radius.circular(7,),
                            bottomRight: Radius.circular(7)
                        ),
                      ),
                      child: Column(
                        children: [
                          Flexible(
                            child: Row(
                              children: [
                                const SizedBox(width:8,),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: const [
                                    SizedBox(height: 10,),
                                    Text('Hair Cut',
                                      style:  TextStyle(
                                          fontFamily: 'font1',
                                          color: AppStyles.secondaryColor,
                                          fontWeight: FontWeight.bold,
                                          fontSize:AppStyles.extraSmallTextSize),
                                    ),
                                    SizedBox(height:5,),
                                    Text('20 Types',
                                      style:  TextStyle(
                                          fontFamily: 'font1',
                                          color: AppStyles.grey,
                                          fontWeight: FontWeight.bold,
                                          fontSize:13),
                                    ),
                                  ],
                                ),
                                const Spacer(),
                                Container(
                                  height:90,
                                  width: 120,
                                  decoration: const BoxDecoration(
                                    color: AppStyles.secondaryColor,
                                    borderRadius: BorderRadius.only(
                                        topRight: Radius.circular(7,),
                                        bottomRight: Radius.circular(7)
                                    ),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(10.0),
                                    child: Center(
                                      child: DropdownButton(
                                        dropdownColor:AppStyles.secondaryColor,
                                        value: dropDownValue1,
                                        icon: const Icon(
                                          Icons.arrow_drop_down,
                                          size: 30,
                                          color: Colors.white, // <-- SEE HERE
                                        ),
                                        isExpanded: true,
                                        underline: Container(),
                                        items: items.map((String item) {
                                          return DropdownMenuItem(
                                            value: item,
                                            child: Text(item,
                                              style: const TextStyle(
                                                  color: AppStyles.white,
                                                  fontFamily: 'font1',
                                                  fontWeight: FontWeight.bold,
                                                  letterSpacing: 0.5,
                                                  fontSize: 15,
                                              ),
                                            ),
                                          );
                                        }).toList(),
                                        onChanged: (String? newValue) {
                                          setState(() {
                                            dropDownValue1 = newValue!;
                                          });
                                        },
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset('assets/images/image/4.png',
                      height: 100,
                      width: 100,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Flexible(
                    child: Container(
                      height: 60,
                      width: MediaQuery.of(context).size.width,
                      decoration: const BoxDecoration(
                        color: AppStyles.transperblue,
                        borderRadius: BorderRadius.only(
                            topRight: Radius.circular(7,),
                            bottomRight: Radius.circular(7)
                        ),
                      ),
                      child: Column(
                        children: [
                          Flexible(
                            child: Row(
                              children: [
                                const SizedBox(width:8,),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: const [
                                    SizedBox(height: 10,),
                                    Text('Hair Style',
                                      style:  TextStyle(
                                          fontFamily: 'font1',
                                          color: AppStyles.secondaryColor,
                                          fontWeight: FontWeight.bold,
                                          fontSize:AppStyles.extraSmallTextSize),
                                    ),
                                    SizedBox(height:5,),
                                    Text('15 Types',
                                      style:  TextStyle(
                                          fontFamily: 'font1',
                                          color: AppStyles.grey,
                                          fontWeight: FontWeight.bold,
                                          fontSize:13),
                                    ),
                                  ],
                                ),
                                const Spacer(),
                                Container(
                                  height:90,
                                  width: 120,
                                  decoration: const BoxDecoration(
                                    color: AppStyles.secondaryColor,
                                    borderRadius: BorderRadius.only(
                                        topRight: Radius.circular(7,),
                                        bottomRight: Radius.circular(7)
                                    ),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(10.0),
                                    child: Center(
                                      child: DropdownButton(
                                        dropdownColor:AppStyles.secondaryColor,
                                        value: dropDownValue2,
                                        icon: const Icon(
                                          Icons.arrow_drop_down,
                                          size: 30,
                                          color: Colors.white, // <-- SEE HERE
                                        ),
                                        isExpanded: true,
                                        underline: Container(),
                                        items: items.map((String item) {
                                          return DropdownMenuItem(
                                            value: item,
                                            child: Text(
                                              item,
                                              style: const TextStyle(
                                                  color: AppStyles.white,
                                                  fontFamily: 'font1',
                                                  fontWeight: FontWeight.bold,
                                                  letterSpacing: 0.5,
                                                  fontSize: 15,
                                              ),
                                            ),
                                          );
                                        }).toList(),
                                        onChanged: (String? newValue) {
                                          setState(() {
                                            dropDownValue2 = newValue!;
                                          });
                                        },
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset('assets/images/image/3.png',
                      height: 100,
                      width: 100,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Flexible(
                    child: Container(
                      height: 60,
                      width: MediaQuery.of(context).size.width,
                      decoration: const BoxDecoration(
                        color: AppStyles.transperblue,
                        borderRadius: BorderRadius.only(
                            topRight: Radius.circular(7,),
                            bottomRight: Radius.circular(7)
                        ),
                      ),
                      child: Column(
                        children: [
                          Flexible(
                            child: Row(
                              children: [
                                const SizedBox(width:8,),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: const [
                                    SizedBox(height: 10,),
                                    Text('Hair Treatment',
                                      style:  TextStyle(
                                          fontFamily: 'font1',
                                          color: AppStyles.secondaryColor,
                                          fontWeight: FontWeight.bold,
                                          fontSize:AppStyles.extraSmallTextSize),
                                    ),
                                    SizedBox(height:5,),
                                    Text('12 Types',
                                      style:  TextStyle(
                                          fontFamily: 'font1',
                                          color: AppStyles.grey,
                                          fontWeight: FontWeight.bold,
                                          fontSize:13),
                                    ),
                                  ],
                                ),
                                const Spacer(),
                                Container(
                                  height:90,
                                  width: 120,
                                  decoration: const BoxDecoration(
                                    color: AppStyles.secondaryColor,
                                    borderRadius: BorderRadius.only(
                                        topRight: Radius.circular(7,),
                                        bottomRight: Radius.circular(7)
                                    ),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(10.0),
                                    child: Center(
                                      child: DropdownButton(
                                        dropdownColor:AppStyles.secondaryColor,
                                        value: dropDownValue3,
                                        icon: const Icon(
                                          Icons.arrow_drop_down,
                                          size: 30,
                                          color: Colors.white, // <-- SEE HERE
                                        ),
                                        isExpanded: true,
                                        underline: Container(),
                                        items: items.map((String item) {
                                          return DropdownMenuItem(
                                            value: item,
                                            child: Text(
                                              item,
                                              style: const TextStyle(
                                                  color: AppStyles.white,
                                                  fontFamily: 'font1',
                                                  fontWeight: FontWeight.bold,
                                                  letterSpacing: 0.5,
                                                  fontSize: 15,
                                                ),
                                              ),
                                          );
                                        }).toList(),
                                        onChanged: (String? newValue) {
                                          setState(() {
                                            dropDownValue3 = newValue!;
                                          });
                                        },
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset('assets/images/image/1.png',
                      height: 100,
                      width: 100,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Flexible(
                    child: Container(
                      height: 60,
                      width: MediaQuery.of(context).size.width,
                      decoration: const BoxDecoration(
                        color: AppStyles.transperblue,
                        borderRadius: BorderRadius.only(
                            topRight: Radius.circular(7,),
                            bottomRight: Radius.circular(7)
                        ),
                      ),
                      child: Column(
                        children: [
                          Flexible(
                            flex: 10,
                            child: Row(
                              children: [
                                const SizedBox(width:8,),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: const [
                                    SizedBox(height: 10,),
                                    Text('Makeup',
                                      style:  TextStyle(
                                          fontFamily: 'font1',
                                          color: AppStyles.secondaryColor,
                                          fontWeight: FontWeight.bold,
                                          fontSize:AppStyles.extraSmallTextSize),
                                    ),
                                    SizedBox(height:5,),
                                    Text('20 Types',
                                      style:  TextStyle(
                                          fontFamily: 'font1',
                                          color: AppStyles.grey,
                                          fontWeight: FontWeight.bold,
                                          fontSize:13),
                                    ),
                                  ],
                                ),
                                const Spacer(),
                                Container(
                                  height:90,
                                  width: 120,
                                  decoration: const BoxDecoration(
                                    color: AppStyles.secondaryColor,
                                    borderRadius: BorderRadius.only(
                                        topRight: Radius.circular(7,),
                                      bottomRight: Radius.circular(7)
                                    ),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(10.0),
                                    child: Center(
                                      child: DropdownButton(
                                        dropdownColor:AppStyles.secondaryColor,
                                        value: dropDownValue4,
                                        icon: const Icon(
                                          Icons.arrow_drop_down,
                                          size: 30,
                                          color: Colors.white, // <-- SEE HERE
                                        ),
                                        isExpanded: true,
                                        underline: Container(),
                                        items: items.map((String item) {
                                          return DropdownMenuItem(
                                            value: item,
                                            child: Text(
                                              item,
                                              style: const TextStyle(
                                                  color: AppStyles.white,
                                                  fontWeight: FontWeight.bold,
                                                  fontFamily: 'font1',
                                                  letterSpacing: 0.5,
                                                  fontSize: 15,
                                              ),
                                            ),
                                          );
                                        }).toList(),
                                        onChanged: (String? newValue) {
                                          setState(() {
                                            dropDownValue4 = newValue!;
                                          });
                                        },
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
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
}
