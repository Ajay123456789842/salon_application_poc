import 'package:flutter/material.dart';
import 'package:salon_user/appstyle/app_styles.dart';
import 'package:salon_user/widget/BackWidget.dart';
// ignore: camel_case_types
class mycoupen extends StatefulWidget {
  const mycoupen({Key? key}) : super(key: key);

  @override
  State<mycoupen> createState() {
    return _mycoupenState();
  }
}

// ignore: camel_case_types
class _mycoupenState extends State<mycoupen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:AppStyles.primaryMainColor,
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
                        SizedBox(height:70,),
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
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(40),
                      topRight:Radius.circular(40) ,
                    )
                ),
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Column(
                    children: [
                      const SizedBox(height: 20,),
                      const Text('My Coupon',
                        style:  TextStyle(
                            fontFamily: 'font1',
                            color: AppStyles.secondaryColor,
                            fontWeight: FontWeight.bold,
                            fontSize: AppStyles.fullTextSize),
                      ),
                      const SizedBox(height:30,),
                      _mycoupon(context),
                    ],
                  ),
                ),
              ),
            ],
          )
      ),
    );
  }
  Widget _mycoupon(BuildContext context){
    return Column(
     children: [
       Container(
           height: 90,
           width:MediaQuery.of(context).size.width,
           decoration: const BoxDecoration(
             borderRadius: BorderRadius.all(Radius.circular(15)),
             color: AppStyles.transperblue,
           ),
           child: Padding(
             padding: const EdgeInsets.only(left:5,right: 10),
             child: Row(
               children: [
                 ClipRRect(
                   borderRadius: const BorderRadius.all(Radius.circular(15) ),
                   child: Image.asset('assets/images/image/4.png',
                     height: 80,
                     width: 80,
                     fit: BoxFit.cover,
                   ),
                 ),const SizedBox(width:10,),
                 Column(
                   crossAxisAlignment: CrossAxisAlignment.start,
                   mainAxisAlignment: MainAxisAlignment.center,
                   children:const [
                     Text('\$50 off',
                       style: TextStyle(
                           fontFamily: 'font1',
                           color: AppStyles.secondaryColor,
                           fontWeight: FontWeight.bold,
                           letterSpacing: 0.0,
                           fontSize:17),
                     ),
                     Text('Life Style Beauty Parlour',
                       style: TextStyle(
                           fontFamily: 'font1',
                           color: AppStyles.primaryMainColor,
                           fontWeight: FontWeight.bold,
                           letterSpacing: 0.0,
                           fontSize:13),
                     ),
                     Text('Coupon Numbers: 123456',
                       style: TextStyle(
                           fontFamily: 'font1',
                           color: AppStyles.grey,
                           fontWeight: FontWeight.bold,
                           letterSpacing: 0.0,
                           fontSize:13),
                     ),
                   ],
                 )
               ],
             ),
           )
       ),
       const SizedBox(height: 10,),
       Container(
           height: 90,
           width:MediaQuery.of(context).size.width,
           decoration: const BoxDecoration(
             borderRadius: BorderRadius.all(Radius.circular(15)),
             color: AppStyles.transperblue,
           ),
           child: Padding(
             padding: const EdgeInsets.only(left:5,right: 10),
             child: Row(
               children: [
                 ClipRRect(
                   borderRadius: const BorderRadius.all(Radius.circular(15) ),
                   child: Image.asset('assets/images/image/1.png',
                     height: 80,
                     width: 80,
                     fit: BoxFit.cover,
                   ),
                 ),const SizedBox(width:10,),
                 Column(
                   crossAxisAlignment: CrossAxisAlignment.start,
                   mainAxisAlignment: MainAxisAlignment.center,
                   children: const [
                     Text('\$20 off',
                       style: TextStyle(
                           fontFamily: 'font1',
                           color: AppStyles.secondaryColor,
                           fontWeight: FontWeight.bold,
                           letterSpacing: 0.0,
                           fontSize:17),
                     ),
                     Text('Mordern Beauty Salon',
                       style: TextStyle(
                           fontFamily: 'font1',
                           color: AppStyles.primaryMainColor,
                           fontWeight: FontWeight.bold,
                           letterSpacing: 0.0,
                           fontSize:13),
                     ),
                     Text('Coupon Numbers: 2578963',
                       style: TextStyle(
                           fontFamily: 'font1',
                           color: AppStyles.grey,
                           fontWeight: FontWeight.bold,
                           letterSpacing: 0.0,
                           fontSize:13),
                     ),
                   ],
                 )
               ],
             ),
           )
       ),
       const SizedBox(height: 10,),
       Container(
           height: 90,
           width:MediaQuery.of(context).size.width,
           decoration: const BoxDecoration(
             borderRadius: BorderRadius.all(Radius.circular(15)),
             color: AppStyles.transperblue,
           ),
           child: Padding(
             padding: const EdgeInsets.only(left:5,right: 10),
             child: Row(
               children: [
                 ClipRRect(
                   borderRadius: const BorderRadius.all(Radius.circular(15) ),
                   child: Image.asset('assets/images/image/3.png',
                     height: 80,
                     width: 80,
                     fit: BoxFit.cover,
                   ),
                 ),const SizedBox(width:10,),
                 Column(
                   crossAxisAlignment: CrossAxisAlignment.start,
                   mainAxisAlignment: MainAxisAlignment.center,
                   children: const [
                     Text('\$30 off',
                       style: TextStyle(
                           fontFamily: 'font1',
                           color: AppStyles.secondaryColor,
                           fontWeight: FontWeight.bold,
                           letterSpacing: 0.0,
                           fontSize:17),
                     ),
                     Text('Beauty for Girls',
                       style: TextStyle(
                           fontFamily: 'font1',
                           color: AppStyles.primaryMainColor,
                           fontWeight: FontWeight.bold,
                           letterSpacing: 0.0,
                           fontSize:13),
                     ),
                     Text('Coupon Numbers: 4000256',
                       style: TextStyle(
                           fontFamily: 'font1',
                           color: AppStyles.grey,
                           fontWeight: FontWeight.bold,
                           letterSpacing: 0.0,
                           fontSize:13),
                     ),
                   ],
                 )
               ],
             ),
           )
       ),
       const SizedBox(height: 10,),
       Container(
           height: 90,
           width:MediaQuery.of(context).size.width,
           decoration: const BoxDecoration(
             borderRadius: BorderRadius.all(Radius.circular(15)),
             color: AppStyles.transperblue,
           ),
           child: Padding(
             padding: const EdgeInsets.only(left:5,right: 10),
             child: Row(
               children: [
                 ClipRRect(
                   borderRadius: const BorderRadius.all(Radius.circular(15) ),
                   child: Image.asset('assets/images/image/2.png',
                     height: 80,
                     width: 80,
                     fit: BoxFit.cover,
                   ),
                 ),const SizedBox(width:10,),
                 Column(
                   crossAxisAlignment: CrossAxisAlignment.start,
                   mainAxisAlignment: MainAxisAlignment.center,
                   children: const [
                     Text('\$50 off',
                       style: TextStyle(
                           fontFamily: 'font1',
                           color: AppStyles.secondaryColor,
                           fontWeight: FontWeight.bold,
                           letterSpacing: 0.0,
                           fontSize:17),
                     ),
                     Text('Women World Beauty',
                       style: TextStyle(
                           fontFamily: 'font1',
                           color: AppStyles.primaryMainColor,
                           fontWeight: FontWeight.bold,
                           letterSpacing: 0.0,
                           fontSize:13),
                     ),
                     Text('Coupon Numbers: 321564',
                       style: TextStyle(
                           fontFamily: 'font1',
                           color: AppStyles.grey,
                           fontWeight: FontWeight.bold,
                           letterSpacing: 0.0,
                           fontSize:13),
                     ),
                   ],
                 )
               ],
             ),
           )
       ), 
       const SizedBox(height: 20,),
       const Align(
         alignment: Alignment.topLeft,
         child: Text('Top Coupon this week',
           style:  TextStyle(
               fontFamily: 'font1',
               color: AppStyles.primaryMainColor,
               fontWeight: FontWeight.bold,
               fontSize: AppStyles.extraSmallTextSize),
         ),
       ),
       const SizedBox(height: 10,),
       Container(
           height: 90,
           width:MediaQuery.of(context).size.width,
           decoration: const BoxDecoration(
             borderRadius: BorderRadius.all(Radius.circular(15)),
             color: AppStyles.transperblue,
           ),
           child: Padding(
             padding: const EdgeInsets.only(left:5,right: 10),
             child: Row(
               children: [
                 ClipRRect(
                   borderRadius: const BorderRadius.all(Radius.circular(15) ),
                   child: Image.asset('assets/images/image/3.png',
                     height: 80,
                     width: 80,
                     fit: BoxFit.cover,
                   ),
                 ),const SizedBox(width:10,),
                 Column(
                   crossAxisAlignment: CrossAxisAlignment.start,
                   mainAxisAlignment: MainAxisAlignment.center,
                   children: const [
                     Text('\$100 off',
                       style: TextStyle(
                           fontFamily: 'font1',
                           color: AppStyles.secondaryColor,
                           fontWeight: FontWeight.bold,
                           letterSpacing: 0.0,
                           fontSize:17),
                     ),
                     Text('Super Parlour',
                       style: TextStyle(
                           fontFamily: 'font1',
                           color: AppStyles.primaryMainColor,
                           fontWeight: FontWeight.bold,
                           letterSpacing: 0.0,
                           fontSize:13),
                     ),
                     Text('Coupon Numbers: 856974',
                       style: TextStyle(
                           fontFamily: 'font1',
                           color: AppStyles.grey,
                           fontWeight: FontWeight.bold,
                           letterSpacing: 0.0,
                           fontSize:13),
                     ),
                   ],
                 )
               ],
             ),
           )
       ),
     ],
    );
  }
}
