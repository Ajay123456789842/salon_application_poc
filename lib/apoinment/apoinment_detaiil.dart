import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:salon_user/appstyle/app_styles.dart';
import 'package:salon_user/barber/barber_detail_screen.dart';
import 'package:salon_user/data/all_list.dart';
import 'package:salon_user/userinvoice/user_invoice.dart';
import 'package:salon_user/widget/BackWidget.dart';
import 'package:salon_user/widget/button_widget.dart';
import 'package:table_calendar/table_calendar.dart';

class Apoinmentdetaiil extends StatefulWidget {
  const Apoinmentdetaiil({Key? key}) : super(key: key);

  @override
  State<Apoinmentdetaiil> createState() => _ApoinmentdetaiilState();
}

class _ApoinmentdetaiilState extends State<Apoinmentdetaiil> {
  DateTime _choseDate = DateTime.now();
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
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(
                      height: 20,
                    ),
                    apoinment(context),
                    const SizedBox(
                      height: 10,
                    ),
                    const Align(
                      alignment: Alignment.topLeft,
                      child: Text(
                        'Available Slot',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppStyles.primaryMainColor,
                        ),
                      ),
                    ),
                    avalibleSlot(context),
                    const SizedBox(
                      height: 10,
                    ),
                    _nextButton(context)
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget apoinment(BuildContext context) {
    return Column(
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
          'assets/images/stap/step1.png',
          height: 70,
          fit: BoxFit.cover,
        ),
        const SizedBox(
          height: 40,
        ),
        Container(
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
              color: AppStyles.transpergrey,
              borderRadius: BorderRadius.circular(15)),
          child: TableCalendar(
            selectedDayPredicate: (day) {
              return isSameDay(_choseDate, day);
            },
            onDaySelected: (selectedDay, focusedDay) {
              setState(() {
                _choseDate = selectedDay;
              });
            },
            firstDay: DateTime.utc(2000, 01, 01),
            lastDay: DateTime.utc(3000, 01, 01),
            focusedDay: DateTime.now(),
            calendarFormat: CalendarFormat.week,
            startingDayOfWeek: StartingDayOfWeek.sunday,
            headerStyle: const HeaderStyle(
              titleCentered: true,
              formatButtonVisible: false,
              titleTextStyle: TextStyle(
                color: AppStyles.primaryMainColor,
                fontSize: 20,
              ),
              leftChevronIcon: Icon(
                Icons.arrow_back_ios,
                color: AppStyles.secondaryColor,
                size: 20,
              ),
              rightChevronIcon: Icon(
                Icons.arrow_forward_ios,
                color: AppStyles.secondaryColor,
                size: 20,
              ),
            ),
            daysOfWeekStyle: const DaysOfWeekStyle(
              weekdayStyle: TextStyle(
                color: AppStyles.grey,
              ),
              weekendStyle: TextStyle(color: Colors.grey),
            ),
            calendarStyle: const CalendarStyle(
              weekendTextStyle: TextStyle(
                color: Colors.grey,
              ),
            ),
          ),
        ),
        const SizedBox(
          height: 25,
        ),
        const Align(
          alignment: Alignment.topLeft,
          child: Text(
            'Choose Your Salon Expert',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppStyles.primaryMainColor,
            ),
          ),
        ),
        const SizedBox(
          height: 10,
        ),
        salonList(context),
      ],
    );
  }

  Widget salonList(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 200,
          width: MediaQuery.of(context).size.width,
          child: ListView.builder(
            itemCount: BarberList.Barberr.length,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              Barber barber = BarberList.Barberr[index];
              return Padding(
                padding: const EdgeInsets.only(right: 20),
                child: GestureDetector(
                  child: SizedBox(
                    height: 120,
                    width: 150,
                    child: Column(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10.0),
                          child: Stack(
                            children: [
                              Image.asset(
                                'assets/images/intro/2.png',
                                height: 200,
                                width: 150,
                                fit: BoxFit.cover,
                              ),
                              Column(
                                children: [
                                  const SizedBox(
                                    height: 25,
                                  ),
                                  Center(
                                    child: Image.asset(
                                      barber.image,
                                      height: 175,
                                      width: 350,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ],
                              ),
                              Positioned(
                                top: 30,
                                left: 100,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children:  [
                                    const Icon(
                                      Icons.star,
                                      color: AppStyles.secondaryColor,
                                      size: 15,
                                    ),
                                    Text(barber.rating,
                                      style: const TextStyle(
                                          fontFamily: 'font1',
                                          color: AppStyles.secondaryColor,
                                          letterSpacing: 0.0,
                                          fontSize: 12),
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
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget avalibleSlot(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 340,
          child: GridView.builder(
            physics: const NeverScrollableScrollPhysics(),
            itemCount: SlotList.slott.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisExtent: 50,
            ),
            itemBuilder: (BuildContext context, index) {
              Slot slot = SlotList.slott[index];
              return TextButton(
                onPressed: () {
                  if (slot.isAvailable) {
                    setState(() {
                      if (slot.isSelected == true) {
                        slot.isSelected = false;
                      }
                      else {
                        slot.isSelected = true;
                      }
                    });
                  } else {
                    Fluttertoast.showToast(msg: 'Is Not Available');
                  }
                },
                child: Container(
                  height: 40,
                  width: 150,
                  decoration: BoxDecoration(
                      color: slot.isSelected == true && slot.isAvailable
                          ? const Color(0xFF454D7D) : slot.isAvailable ? const Color(0xffffffff) : const Color(0xFFF5743B),
                      border: Border.all(
                          color: Colors.black.withOpacity(0.3), width: 1),
                      borderRadius:
                          const BorderRadius.all(Radius.circular(10))),
                  child: Center(
                    child: Text(
                      slot.time,
                      style: const TextStyle(
                          fontSize: 15,
                          color: Colors.black,
                          fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _nextButton(BuildContext context) {
    return Column(
      children: [
        Button(
            title: 'Next',
            onClick: () {
              Navigator.of(context)
                  .push(MaterialPageRoute(builder: (_) => const userinvoice()));
            })
      ],
    );
  }
}
