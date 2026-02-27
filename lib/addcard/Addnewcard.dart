import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:salon_user/appstyle/app_styles.dart';
import 'package:salon_user/dashboard/profile.dart';
import 'package:salon_user/widget/BackWidget.dart';
import 'package:salon_user/widget/button_widget.dart';

class Addcard extends StatefulWidget {
  const Addcard({Key? key}) : super(key: key);

  @override
  State<Addcard> createState() => _AddcardState();
}

class _AddcardState extends State<Addcard> {
  int id = 0;
  final dateInput = TextEditingController();
  late DateTime _myDateTime;
  String expDate = 'exp date';
  @override
  void dispose() {
    // Clean up the controller when the widget is removed
    dateInput.dispose();
    super.dispose();
  }

  var items = ['Master Card', 'Visa Card', 'Credit Card'];
  String dropdownvalue = 'Master Card';
  final _fromkey = GlobalKey<FormState>();
  late DateTime _selectedDate;
  TextEditingController _textEditingController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                height:MediaQuery.of(context).size.height,
                width: MediaQuery.of(context).size.width,
                decoration: const BoxDecoration(
                    color: Colors.white,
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
                      const Text(
                        'My Card',
                        style: TextStyle(
                            fontFamily: 'font1',
                            color: AppStyles.secondaryColor,
                            fontWeight: FontWeight.bold,
                            fontSize: AppStyles.fullTextSize),
                      ),
                      const SizedBox(
                        height: 30,
                      ),
                      Row(
                        children: [
                          const SizedBox(
                            width: 20,
                          ),
                          Radio(
                              value: 1,
                              activeColor: AppStyles.secondaryColor,
                              groupValue: id,
                              onChanged: (val) {
                                setState(() {
                                  id = 1;
                                });
                              }),
                          Image.asset(
                            'assets/images/card/credit_card.png',
                            height: 30,
                            width: 40,
                            fit: BoxFit.cover,
                          ),
                          Radio(
                              value: 2,
                              groupValue: id,
                              activeColor: AppStyles.secondaryColor,
                              onChanged: (val) {
                                setState(() {
                                  id = 2;
                                });
                              }),
                          Image.asset(
                            'assets/images/card/visa.png',
                            height: 30,
                            width: 40,
                            fit: BoxFit.cover,
                          ),
                          Radio(
                              value: 3,
                              groupValue: id,
                              activeColor: AppStyles.secondaryColor,
                              onChanged: (val) {
                                setState(() {
                                  id = 3;
                                });
                              }),
                          Text(
                            'Cash',
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: id == 3
                                    ? AppStyles.secondaryColor
                                    : AppStyles.primaryMainColor,
                                fontFamily: 'font1',
                                letterSpacing: 0.0,
                                fontSize: 15),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Row(
                        children: [
                          Image.asset(
                            'assets/images/icon/plus.png',
                            height: 35,
                            width: 35,
                            fit: BoxFit.cover,
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          const Text(
                            'Add New Card',
                            style: TextStyle(
                                fontFamily: 'font1',
                                color: AppStyles.primaryMainColor,
                                fontWeight: FontWeight.bold,
                                fontSize: AppStyles.smallTextSize),
                          )
                        ],
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      _myCoupon(context),
                      const SizedBox(
                        height: 15,
                      ),
                      _savecardbutton(context)
                    ],
                  ),
                ),
              ),
            ],
          )),
    );
  }

  Widget _myCoupon(BuildContext context) {
    return Form(
      key: _fromkey,
      child: Column(
        children: [
          SizedBox(
            height: 70,
            width: MediaQuery.of(context).size.width,
            child: TextFormField(
              //  controller: CardType,
              //   validator: (value) {
              //     if (value!.isEmpty) {
              //       return 'Please enter card name';
              //     }
              //     return null;
              //   },
              decoration: InputDecoration(
                fillColor: AppStyles.transperblue.withOpacity(0.7),
                border: const OutlineInputBorder(),
                filled: true,
                hintText: "Card Type",
                hintStyle: const TextStyle(
                    fontFamily: 'font1',
                    fontWeight: FontWeight.bold,
                    color: Colors.grey,
                    letterSpacing: 0.0,
                    fontSize: 15),
                // contentPadding: const EdgeInsets.symmetric(vertical: 20),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30.0),
                  borderSide: BorderSide(
                    color: AppStyles.transperblue.withOpacity(0.7),
                    width: 0.0,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30.0),
                  borderSide: BorderSide(
                      color: AppStyles.transperblue.withOpacity(0.7),
                      width: 0.0),
                ),
              ),
              autofocus: true,
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          SizedBox(
            height: 70,
            width: MediaQuery.of(context).size.width,
            child: TextFormField(
              keyboardType: TextInputType.number,
              // validator: (value) {
              //   if (value!.isEmpty) {
              //     return 'Please enter card number';
              //   }
              //   return null;
              // },
              decoration: InputDecoration(
                fillColor: AppStyles.transperblue.withOpacity(0.7),
                border: const OutlineInputBorder(),
                filled: true,
                hintText: "Card Number",
                hintStyle: const TextStyle(
                    fontFamily: 'font1',
                    fontWeight: FontWeight.bold,
                    color: Colors.grey,
                    letterSpacing: 0.0,
                    fontSize: 15),
                // contentPadding: const EdgeInsets.symmetric(vertical: 20),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30.0),
                  borderSide: BorderSide(
                    color: AppStyles.transperblue.withOpacity(0.7),
                    width: 0.0,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30.0),
                  borderSide: BorderSide(
                      color: AppStyles.transperblue.withOpacity(0.7),
                      width: 0.0),
                ),
              ),
              autofocus: true,
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          SizedBox(
            height: 70,
            width: MediaQuery.of(context).size.width,
            child: TextFormField(
              // controller: CardName,
              //  validator: (value) {
              //    if (value!.isEmpty) {
              //      return 'Please enter card holder name';
              //    }
              //    return null;
              //  },
              decoration: InputDecoration(
                fillColor: AppStyles.transperblue.withOpacity(0.7),
                border: const OutlineInputBorder(),
                filled: true,
                hintText: "Card Holder Name",
                hintStyle: const TextStyle(
                    fontFamily: 'font1',
                    fontWeight: FontWeight.bold,
                    color: Colors.grey,
                    letterSpacing: 0.0,
                    fontSize: 15),
                // contentPadding: const EdgeInsets.symmetric(vertical: 20),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30.0),
                  borderSide: BorderSide(
                    color: AppStyles.transperblue.withOpacity(0.7),
                    width: 0.0,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30.0),
                  borderSide: BorderSide(
                      color: AppStyles.transperblue.withOpacity(0.7),
                      width: 0.0),
                ),
              ),
              autofocus: true,
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          SizedBox(
            height: 70,
            width: MediaQuery.of(context).size.width,
            child: TextFormField(
              controller: dateInput,
              onTap: () async {
                var myDateTime = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(1900),
                  lastDate: DateTime(2100),
                );
                dateInput.text = myDateTime.toString().substring(0, 10);
              },
              // validator: (value) {
              //   if (value!.isEmpty) {
              //     return 'Please enter card ex date';
              //   }
              //   return null;
              // },
              decoration: InputDecoration(
                fillColor: AppStyles.transperblue.withOpacity(0.7),
                border: const OutlineInputBorder(),
                filled: true,
                hintText: "Expiration Date",
                hintStyle: const TextStyle(
                    fontFamily: 'font1',
                    fontWeight: FontWeight.bold,
                    color: Colors.grey,
                    letterSpacing: 0.0,
                    fontSize: 15),
                // contentPadding: const EdgeInsets.symmetric(vertical: 20),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30.0),
                  borderSide: BorderSide(
                    color: AppStyles.transperblue.withOpacity(0.7),
                    width: 0.0,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30.0),
                  borderSide: BorderSide(
                      color: AppStyles.transperblue.withOpacity(0.7),
                      width: 0.0),
                ),
              ),
              autofocus: true,
            ),
          ),
          const SizedBox(height:10),
          SizedBox(
            height: 70,
            width: MediaQuery.of(context).size.width,
            child: TextFormField(
              keyboardType: TextInputType.number,
              // validator: (value) {
              //   if (value!.isEmpty) {
              //     return 'Please enter card cvv number';
              //   }
              //   return null;
              // },
              decoration: InputDecoration(
                fillColor: AppStyles.transperblue.withOpacity(0.7),
                border: const OutlineInputBorder(),
                filled: true,
                hintText: "CVV",
                hintStyle: const TextStyle(
                    fontFamily: 'font1',
                    color: Colors.grey,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.0,
                    fontSize: 15),
                // contentPadding: const EdgeInsets.symmetric(vertical: 20),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30.0),
                  borderSide: BorderSide(
                    color: AppStyles.transperblue.withOpacity(0.7),
                    width: 0.0,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30.0),
                  borderSide: BorderSide(
                      color: AppStyles.transperblue.withOpacity(0.7),
                      width: 0.0),
                ),
              ),
              autofocus: true,
            ),
          ),
        ],
      ),
    );
  }

  Widget _savecardbutton(BuildContext context) {
    return Column(
      children: [
        const SizedBox(
          height: 10,
        ),
        Button(
          onClick: () {
            if (_fromkey.currentState!.validate()) {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => const Profile()));
            }
          },
          title: 'Save Card',
        )
      ],
    );
  }
}
