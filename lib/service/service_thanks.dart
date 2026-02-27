import 'package:flutter/material.dart';
import 'package:salon_user/appstyle/app_styles.dart';
import 'package:salon_user/dashboard/HomePage.dart';
import 'package:salon_user/payment/paymentWidget/amount_container_widget.dart';
import 'package:salon_user/payment/paymentWidget/amount_detail_widget.dart';
import 'package:salon_user/payment/paymentWidget/rating_widget.dart';
import 'package:salon_user/payment/paymentWidget/service_conform_date_widget.dart';
import 'package:salon_user/payment/paymentWidget/service_profile_widget.dart';
import 'package:salon_user/widget/BackWidget.dart';
import 'package:salon_user/widget/button_widget.dart';
// ignore: camel_case_types
class servicethanks extends StatefulWidget {
  const servicethanks({Key? key}) : super(key: key);

  @override
  State<servicethanks> createState() => _servicethanksState();
}

// ignore: camel_case_types
class _servicethanksState extends State<servicethanks> {
  final _fromkey = GlobalKey<FormState>();
  final mnumber = '+91 1234567890';
  String displayName="";
  final myController = TextEditingController();
  TextEditingController comment = TextEditingController();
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
                        SizedBox(height: 70,),
                        BackWidget(),
                      ],
                    )
                ),
              ],
            ),
            Container(
              width: MediaQuery.of(context).size.width,
              decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(40),
                    topRight:Radius.circular(40) ,
                  )
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children:  [
                  const SizedBox(height:30,),
                  const Text(
                    'Thanks, we have completed ',
                    style:  TextStyle(
                        color: AppStyles.secondaryColor,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'font1',
                        letterSpacing: 0.5,
                        fontSize: 20),
                  ),
                  const Text(
                    'your Services!',
                    style:  TextStyle(
                        color: AppStyles.secondaryColor,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'font1',
                        letterSpacing: 0.5,
                        fontSize: 20),
                  ),
                  const ProfileImage(),
                  const ServiceDate(),
                  const SizedBox(height: 10,),
                  const AmountContainer(),
                  const SizedBox(height: 10,),
                  const AmountDetail(),
                  const SizedBox(height: 15,),
                 const RatingWidget(),
                  const SizedBox(height: 15,),
                  _column(context),
                  _finishbutton(context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget _column(BuildContext context){
    return Padding(
      padding: const EdgeInsets.only(left:10,right:10),
      child: Form(
        key: _fromkey,
        child: Column(
          children: [
            const Align(
              alignment: Alignment.topLeft,
              child:  Text(
                   'Your Comment',
                 style:  TextStyle(
              color: AppStyles.primaryMainColor,
              fontWeight: FontWeight.bold,
              fontFamily: 'font1',
              letterSpacing: 0.5,
              fontSize: 20),
               ),
            ),
            const SizedBox(height:10,),
            SizedBox(
              height: 70,
              child: TextFormField(
                // validator: (value) {
                //   if (value!.isEmpty) {
                //     return 'Please enter comment';
                //   }
                //   return null;
                // },
                decoration: InputDecoration(
                  fillColor: AppStyles.transperblue.withOpacity(0.7),
                  border: const OutlineInputBorder(),
                  filled: true,
                  hintText: 'Thank you so much for the wonderful work you do! ',

                  hintStyle:  const TextStyle(
                      color: Colors.grey,
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'font1',
                      fontSize: 15),
                  contentPadding: const EdgeInsets.all(20),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide(
                      color:  AppStyles.transperblue.withOpacity(0.7),
                      width: 0.0,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide(
                        color:   AppStyles.transperblue.withOpacity(0.7),
                        width: 0.0),
                  ),
                ),
                autofocus: false,
              ),
            ),
        const Align(
          alignment: Alignment.topLeft,
          child:  Text(
            'Add a Tip for Evans thomas',
            style:  TextStyle(
                color: AppStyles.primaryMainColor,
                fontWeight: FontWeight.bold,
                fontFamily: 'font1',
                letterSpacing: 0.5,
                fontSize: 20),
          ),
        ),
        const SizedBox(height:10,),
        SizedBox(
          height: 70,
          child: TextFormField(
            controller: myController,

            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              fillColor: AppStyles.transperblue.withOpacity(0.7),
              border: const OutlineInputBorder(),
              filled: true,
              hintText: 'Amount',
              hintStyle:  const TextStyle(
                  color: Colors.grey,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.0,
                  fontFamily: 'font1',
                  fontSize: 15),
              contentPadding: const EdgeInsets.all(20),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30.0),
                borderSide: BorderSide(
                  color:  AppStyles.transperblue.withOpacity(0.7),
                  width: 0.0,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30.0),
                borderSide: BorderSide(
                    color:   AppStyles.transperblue.withOpacity(0.7),
                    width: 0.0),
              ),
            ),
             autofocus: false,
            ),
           ),
           Row(
             mainAxisAlignment: MainAxisAlignment.center,
             children: [
               ButtonTheme(
                 height: 50,
                 minWidth: 80,
                 buttonColor: Colors.white,
                 child: TextButton(
                     style: ButtonStyle(
                         shape:MaterialStateProperty.all(
                           RoundedRectangleBorder(
                               borderRadius: BorderRadius.circular(15.0),
                           side: BorderSide(color: Colors.orange, width: 2)
                           ),
                         ),
                     ),
                     child: Text('\$5'),
                     onPressed: (){
                       setState(() {
                         myController.text='\$5';
                       });
                     }),
               ),
               const SizedBox(width:10),
               ButtonTheme(
                 height: 50,
                 minWidth: 80,
                 buttonColor: Colors.white,
                 child: TextButton(
                     style: ButtonStyle(
                       shape:MaterialStateProperty.all(
                         RoundedRectangleBorder(
                             borderRadius: BorderRadius.circular(15.0),
                             side: BorderSide(color: Colors.orange, width: 2)
                         ),
                       ),
                     ),
                     child: Text('\$15'),
                     onPressed: (){
                       setState(() {
                         myController.text='\$15';
                       });
                     }),
               ),
               const SizedBox(width:10),
               ButtonTheme(
                 height: 50,
                 minWidth: 80,
                 buttonColor: Colors.white,
                 child: TextButton(
                     style: ButtonStyle(
                       shape:MaterialStateProperty.all(
                         RoundedRectangleBorder(
                             borderRadius: BorderRadius.circular(15.0),
                             side: BorderSide(color: Colors.orange, width: 2)
                         ),
                       ),
                     ),
                     child: Text('\$20'),
                     onPressed: (){
                       setState(() {
                         myController.text='\$20';
                       });
                     }),
               ),
               const SizedBox(width:10),
               ButtonTheme(
                 height: 50,
                 minWidth: 80,
                 buttonColor: Colors.white,
                 child: TextButton(
                     style: ButtonStyle(
                       shape:MaterialStateProperty.all(
                         RoundedRectangleBorder(
                             borderRadius: BorderRadius.circular(15.0),
                             side: BorderSide(color: Colors.orange, width: 2)
                         ),
                       ),
                     ),
                     child: Text('\$25'),
                     onPressed: (){
                       setState(() {
                         myController.text='\$25';
                       });
                     }),
               ),
             ],
           )
          ],
        ),
      ),
    );
  }
  Widget _finishbutton(BuildContext context){
    return Padding(
      padding: const EdgeInsets.only(left: 10,right: 10),
      child: Column(
        children: [
          const SizedBox(height: 25,),
          Button(title: 'Done', onClick: (){
            if(_fromkey.currentState!.validate()){
              Navigator.of(context).push(MaterialPageRoute(builder: (_)=>const MyHomePage()));
              }
            }
          ),
          const SizedBox(height: 20,),
        ],
      ),
    );
  }
}

