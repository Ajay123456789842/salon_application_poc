import 'package:flutter/material.dart';
import 'package:salon_user/addcard/Addnewcard.dart';
import 'package:salon_user/appstyle/app_styles.dart';
import 'package:salon_user/payment/paymentWidget/amount_container_widget.dart';
import 'package:salon_user/payment/paymentWidget/amount_detail_widget.dart';
import 'package:salon_user/payment/paymentWidget/service_conform_date_widget.dart';
import 'package:salon_user/payment/payment_success.dart';
import 'package:salon_user/widget/BackWidget.dart';
import 'package:salon_user/widget/button_widget.dart';

class Payment extends StatefulWidget {
  const Payment({Key? key}) : super(key: key);

  @override
  State<Payment> createState() => _PaymentState();
}

enum SingingCharacter { cash, card, mobileBanking }

class _PaymentState extends State<Payment> {
  SingingCharacter _character = SingingCharacter.cash;
  String radioButtonItem = 'Cash';
  int id = 1;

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
                    )),
              ],
            ),
            Container(
              //    height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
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
                  _Stepper(context),
                  const SizedBox(
                    height: 30,
                  ),
                  const Text(
                    'Service Summary',
                    style: TextStyle(
                        color: AppStyles.secondaryColor,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'font1',
                        letterSpacing: 0.0,
                        fontSize: 30),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  const ServiceDate(),
                  const SizedBox(
                    height: 10,
                  ),
                  const AmountContainer(),
                  const SizedBox(
                    height: 10,
                  ),
                  const AmountDetail(),
                  _AmountDeatil(context),
                  _button(context)
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _Stepper(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        children: [
          const Text(
            "Appointment",
            style: TextStyle(
                color: AppStyles.secondaryColor,
                fontWeight: FontWeight.bold,
                fontFamily: 'font1',
                letterSpacing: 0.5,
                fontSize: AppStyles.fullTextSize),
          ),
          const SizedBox(
            height: 20,
          ),
          Image.asset(
            'assets/images/stap/step2.png',
            height: 70,
            fit: BoxFit.cover,
          ),
        ],
      ),
    );
  }

  Widget _AmountDeatil(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        children: [
          const SizedBox(
            height: 10,
          ),
          const Align(
            alignment: Alignment.topLeft,
            child: Text(
              'Payment',
              style: TextStyle(
                  color: AppStyles.primaryMainColor,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'font1',
                  letterSpacing: 0.0,
                  fontSize: 20),
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: MediaQuery.of(context).size.width,
              child: Column(
                children: [
                  Row(
                    children: [
                      Radio(
                        activeColor: Colors.blue,
                        value: SingingCharacter.cash,
                        toggleable: true,
                        autofocus: true,
                        groupValue: _character,
                        onChanged: (SingingCharacter? value) {
                          setState(() {
                            _character = value!;
                          });
                        },
                      ),
                      const Text(
                        'Cash',
                        style: TextStyle(
                            color: AppStyles.primaryMainColor,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.bold,
                            fontSize: 13),
                      ),
                      Radio(
                        activeColor: Colors.blue,
                        value: SingingCharacter.card,
                        toggleable: true,
                        autofocus: true,
                        groupValue: _character,
                        onChanged: (SingingCharacter? value) {
                          setState(() {
                            _character = value!;
                          });
                        },
                      ),
                      Image.asset(
                        "assets/images/card/credit_card.png",
                        height: 30,
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      Image.asset(
                        "assets/images/card/visa.png",
                        height: 30,
                      ),
                      Radio(
                        activeColor: Colors.blue,
                        value: SingingCharacter.mobileBanking,
                        toggleable: true,
                        autofocus: true,
                        groupValue: _character,
                        onChanged: (SingingCharacter? value) {
                          setState(() {
                            _character = value!;
                          });
                        },
                      ),
                      const Text(
                        'Mobile Banking',
                        style: TextStyle(
                            color: AppStyles.primaryMainColor,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.bold,
                            fontSize: 13),
                      ),
                    ],
                  ),
                  _character.toString() == 'SingingCharacter.card'
                      ? Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            SizedBox(
                                height: 150,
                                width: MediaQuery.of(context).size.width,
                                child: ListView.builder(
                                    itemCount: 1,
                                    scrollDirection: Axis.horizontal,
                                    itemBuilder: (context, index) {
                                      return Row(
                                        children: [
                                          ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(15),
                                            child: Image.asset(
                                              "assets/images/card/credit_card.png",
                                              height: 100,
                                              width: 150,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                          const SizedBox(
                                            width: 20,
                                          ),
                                          ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(15),
                                            child: Image.asset(
                                              'assets/images/card/visa.png',
                                              height: 100.0,
                                              width: 150.0,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                          const SizedBox(
                                            width: 20,
                                          ),
                                          GestureDetector(
                                            child: Container(
                                              height: 100.0,
                                              width: 150.0,
                                              decoration: const BoxDecoration(
                                                  color: Colors.grey,
                                                  borderRadius:
                                                      BorderRadius.all(
                                                          Radius.circular(15))),
                                              child: Center(
                                                child: Text(
                                                  'ADD NEW CARD+',
                                                  style: TextStyle(
                                                      color: Colors.black
                                                          .withOpacity(0.4),
                                                      letterSpacing: 0.0,
                                                      fontFamily: 'font1',
                                                      fontSize: 15),
                                                ),
                                              ),
                                            ),
                                            onTap: () {
                                              Navigator.of(context).push(
                                                  MaterialPageRoute(
                                                      builder: (context) =>
                                                          const Addcard()));
                                            },
                                          ),
                                          const SizedBox(
                                            width: 20,
                                          ),
                                        ],
                                      );
                                    })),
                          ],
                        )
                      : Container(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _button(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: Alignment.center,
          child: Button(
            title: 'Confirm',
            onClick: () {
              Navigator.of(context).push(MaterialPageRoute(
                  builder: (context) => const PaymentSuccess()));
            },
          ),
        ),
        const SizedBox(
          height: 10,
        ),
        Align(
          alignment: Alignment.center,
          child: Button(
            onClick: () {
              Navigator.of(context).pop();
              // Navigator.of(context).push(MaterialPageRoute(builder: (_)=>PaymentSuccess()));
            },
            title: 'Cancel',
          ),
        ),
        const SizedBox(
          height: 20,
        ),
      ],
    );
  }
}
