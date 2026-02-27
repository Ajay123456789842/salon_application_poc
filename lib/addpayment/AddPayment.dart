import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:salon_user/addcard/Addnewcard.dart';

class Addpayment extends StatefulWidget {
  const Addpayment({Key? key}) : super(key: key);

  @override
  State<Addpayment> createState() => _AddpaymentState();
}

class _AddpaymentState extends State<Addpayment> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF9A2C92),
      appBar: AppBar(
        centerTitle: false,
        title: Transform(
          transform: Matrix4.translationValues(-30.0, 0.0, 0.0),
          child: GestureDetector(
            onTap: () {
              Navigator.of(context).pop();
            },
            child: Text(
              "Back",
              style: GoogleFonts.montserrat(
                textStyle: const TextStyle(
                    color: Colors.white, letterSpacing: 0.0, fontSize: 18),
              ),
            ),
          ),
        ),
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Colors.white,
          ),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        backgroundColor: const Color(0xFF9A2C92),
        toolbarHeight: 90,
        elevation: 0,
      ),
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
                topRight: Radius.circular(20), topLeft: Radius.circular(20))),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                const SizedBox(
                  height: 30,
                ),
                Align(
                  alignment: Alignment.center,
                  child: Text(
                    "My Coupon",
                    style: GoogleFonts.montserrat(
                      textStyle: const TextStyle(
                          color: Colors.black,
                          letterSpacing: 0.5,
                          fontSize: 22),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 30,
                ),
                Align(
                  alignment: Alignment.center,
                  child: GestureDetector(
                    child: Container(
                      height: 50,
                      width: MediaQuery.of(context).size.width,
                      decoration: const BoxDecoration(
                          color: Color(0xFF9A2C92),
                          borderRadius: BorderRadius.all(Radius.circular(5))),
                      child: Center(
                        child: Text(
                          "ADD NEW CARD +",
                          style: GoogleFonts.montserrat(
                            textStyle: const TextStyle(
                                color: Colors.white,
                                letterSpacing: 0.5,
                                fontSize: 16),
                          ),
                        ),
                      ),
                    ),
                    onTap: () {
                      Navigator.of(context).push(MaterialPageRoute(
                          builder: (context) => const Addcard()));
                    },
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Stack(
                  children: [
                    Image.asset(
                      "assets/images/credit_card.png",
                      height: 250,
                      width: 400,
                    ),
                    Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                              left: 20, bottom: 10, top: 150, right: 180),
                          child: Text(
                            "1234 5678 9011 1213",
                            style: GoogleFonts.montserrat(
                              textStyle: const TextStyle(
                                  color: Colors.white, fontSize: 17),
                            ),
                          ),
                        ),
                        Row(
                          children: [
                            const SizedBox(
                              width: 150,
                            ),
                            Text(
                              'VALID FROM',
                              style: GoogleFonts.montserrat(
                                textStyle: const TextStyle(
                                    color: Colors.white, fontSize: 15),
                              ),
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Text(
                              'VALID THRU',
                              style: GoogleFonts.montserrat(
                                textStyle: const TextStyle(
                                    color: Colors.white, fontSize: 15),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            const SizedBox(
                              width: 30,
                            ),
                            Text(
                              'JASIFA MARIYA',
                              style: GoogleFonts.montserrat(
                                textStyle: const TextStyle(
                                    color: Colors.white, fontSize: 15),
                              ),
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Text(
                              '12/20',
                              style: GoogleFonts.montserrat(
                                textStyle: const TextStyle(
                                    color: Colors.white, fontSize: 15),
                              ),
                            ),
                            const SizedBox(
                              width: 60,
                            ),
                            Text(
                              '11/25',
                              style: GoogleFonts.montserrat(
                                textStyle: const TextStyle(
                                    color: Colors.white, fontSize: 15),
                              ),
                            ),
                          ],
                        )
                      ],
                    )
                  ],
                ),
                const SizedBox(
                  height: 10,
                ),
                Stack(
                  children: [
                    Image.asset(
                      "assets/images/visa.png",
                      height: 250,
                      width: 400,
                    ),
                    Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                              left: 5, bottom: 10, top: 150, right: 180),
                          child: Text(
                            "1234 5678 9011 1213",
                            style: GoogleFonts.montserrat(
                              textStyle: const TextStyle(
                                  color: Colors.white, fontSize: 17),
                            ),
                          ),
                        ),
                        Row(
                          children: [
                            const SizedBox(
                              width: 150,
                            ),
                            Text(
                              'VALID FROM',
                              style: GoogleFonts.montserrat(
                                textStyle: const TextStyle(
                                    color: Colors.white, fontSize: 15),
                              ),
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Text(
                              'VALID THRU',
                              style: GoogleFonts.montserrat(
                                textStyle: const TextStyle(
                                    color: Colors.white, fontSize: 15),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            const SizedBox(
                              width: 30,
                            ),
                            Text(
                              'JASIFA MARIYA',
                              style: GoogleFonts.montserrat(
                                textStyle: const TextStyle(
                                    color: Colors.white, fontSize: 15),
                              ),
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Text(
                              '12/20',
                              style: GoogleFonts.montserrat(
                                textStyle: const TextStyle(
                                    color: Colors.white, fontSize: 15),
                              ),
                            ),
                            const SizedBox(
                              width: 60,
                            ),
                            Text(
                              '11/25',
                              style: GoogleFonts.montserrat(
                                textStyle: const TextStyle(
                                    color: Colors.white, fontSize: 15),
                              ),
                            ),
                          ],
                        )
                      ],
                    )
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
