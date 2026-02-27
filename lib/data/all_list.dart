import 'package:flutter/material.dart';

class PopularParlourSearch {
  final int id;
  final String name;
  final String image;
  final String title;
  final String rating;
  final String reviews;
  final String status;
  final String km;
  final String open;

  const PopularParlourSearch(
      {required this.id,
      required this.name,
        required  this.km,
      required this.image,
      required this.title,
      required this.rating,
      required this.reviews,
      required this.status,
      required this.open});
}

class PopularParlourSearchList {
  static List<PopularParlourSearch> list() {
    const data = <PopularParlourSearch>[
      PopularParlourSearch(
          id: 1,
          image: 'assets/images/image/2.png',
          name: 'Life Style Beauty Parlour',
          title: 'Happy with life Beauty',
          rating: '5.0',
          reviews: '4',
          status: 'open',
          open: '9.00am - 7.00pm',
        km:'10km'
      ),
      PopularParlourSearch(
          id: 2,
          name: 'Super Parlour',
          title: 'A mordern beauty shop',
          image: 'assets/images/image/4.png',
          rating: '4.5',
          reviews: '3',
          status: 'open',
          open: '8:00am to 7:00pm',
          km: '7km'),
      PopularParlourSearch(
          id: 3,
          image: 'assets/images/image/1.png',
          name: 'Beauty for Girls',
          title: 'We care your beauty',
          rating: '5.0',
          reviews: '3',
          status: 'Close',
          open: '8:00am to 10:00pm',
          km: '8km'),
      PopularParlourSearch(
          id: 4,
          image: 'assets/images/image/3.png',
          name: 'Mordern Beauty Salon',
          title: 'ife is beauty of leady',
          rating: '5.0',
          reviews: '4.3',
          status: 'Close',
          open: '7:00am to 9:00pm',
          km: '6km'),
      PopularParlourSearch(
          id: 3,
          image: 'assets/images/image/1.png',
          name: 'Women World Beauty',
          title: 'We care your skin care',
          rating: '5.0',
          reviews: '4.2',
          status: 'Close',
          open: '10:00am to 10:00pm',
          km: '9km'),
    ];
    return data;
  }
}

class PopularParlour {
  final int id;
  final String name;
  final String image;
  final String address;
  final String location;
  final String rating;
  final String reviews;
  final String status;

  const PopularParlour(
       {
    required this.id,
         required  this.address,
    required this.name,
    required this.image,
    required this.location,
    required this.rating,
    required this.reviews,
    required this.status,
  });
}

class PopularParlourList {
  static List<PopularParlour> list() {
    const data = <PopularParlour>[
      PopularParlour(
        id: 1,
        image: 'assets/images/image/5.jpg',
        name: 'King Spa Pro',
        location: 'Capetown City',
        rating: '4.5',
        reviews: '4.5',
        status: 'open',
        address: 'David Cameron,10 downing street Capetown City',
      ),
      PopularParlour(
        id: 2,
        name: 'Women World Beauty',
        location: 'London City',
        image: 'assets/images/image/6.png',
        rating: '4.3',
        reviews: '4.3',
        status: 'open',
        address: '22,Elysees Road,London City',
      ),
      PopularParlour(
        id: 3,
        image: 'assets/images/image/1.png',
        name: 'Beauty for Girls',
        location: 'Kingdom City',
        rating: '4.2',
        reviews: '4.2',
        status: 'Close',
        address: '2045 Royal Road,st pual, Kingdom City',
      ),
    ];
    return data;
  }
}

class PopularCategory {
  final int id;
  final String name;
  final String image;
  final String places;

  const PopularCategory(
      {required this.id,
      required this.name,
      required this.image,
      required this.places});
}

class PopularCategoryList {
  // ignore: non_constant_identifier_names
  static final PopularCategoryy = [
    const PopularCategory(
      id: 1,
      name: 'Facial Makeup',
      image: 'assets/images/popular_category/1.png',
      places: '78',
    ),
    const PopularCategory(
      id: 2,
      name: 'Glowing Skin',
      image: 'assets/images/popular_category/2.png',
      places: '82',
    ),
    const PopularCategory(
      id: 3,
      name: 'Screen Treatment',
      image: 'assets/images/popular_category/3.png',
      places: '52',
    ),
  ];
}

class NearBy {
  final int id;
  final String name;
  final String image;
  final String location;
  final String rating;
  final String status;

  const NearBy(
      {required this.id,
      required this.name,
      required this.image,
      required this.location,
      required this.rating,
      required this.status});
}

class NearByList {
  // ignore: non_constant_identifier_names
  static final Nearbyy = [
    const NearBy(
        id: 1,
        name: 'Modern Beauty Parlour',
        image: 'assets/images/nearby/1.png',
        location: 'Captown City',
        rating: '4.0',
        status: 'open'),
    const NearBy(
        id: 2,
        name: 'Beauty Girls',
        image: 'assets/images/nearby/2.png',
        location: 'Montan Plaza',
        rating: '4.5',
        status: 'close'),
  ];
}

class Barber {
  final int id;
  final String name;
  final String image;
  final String specialist;
  final String rating;
  final String reviews;
  final String adddress;

  const Barber(
      {required this.id,
      required this.name,
      required this.image,
      required this.specialist,
      required this.rating,
        required this.adddress,
      required this.reviews});
}

class BarberList {
  // ignore: non_constant_identifier_names
  static final Barberr = [
    const Barber(
        id: 1,
        name: 'Jolly Grande',
        image: 'assets/images/salon/PNG 6.png',
        specialist: 'Spa & Skin Specialist',
        rating: '4.2',
        adddress: '3909 Witmer Rd, Niagara Falls, NY 14305, US',
        reviews: '120'),
    const Barber(
        id: 2,
        name: 'Markal Hums',
        image: 'assets/images/salon/PNG 2.png',
        specialist: 'Body & Skin Specialist',
        rating: '4.8',
        adddress: '793 Center St, Lewiston, NY 14092, UK',
        reviews: '120'),
    const Barber(
        id: 3,
        name: 'Lifsa Zuli',
        image: 'assets/images/salon/PNG 5.png',
        specialist: 'Hair Specialist',
        rating: '4.5',
        adddress: '15205 North Kirkland Blvd UK',
        reviews: '120'),
    const Barber(
        id: 4,
        name: 'Washin Tomas',
        image: 'assets/images/salon/PNG 3.png',
        specialist: 'Massage Specialist',
        rating: '4.0',
        adddress: '13th Street. 47 W 13th St, New York',
        reviews: '52'),
  ];
}

class Service {
  final int id;
  final String name;
  final String image;
  final String title2;
  final List<String> serviceList;

  const Service({
    required this.id,
    required this.name,
    required this.image,
    required this.title2,
    required this.serviceList,
  });
}

class ServiceList {
  // ignore: non_constant_identifier_names
  static final Servicee = [
    const Service(
      id: 1,
      name: "Hair cut",
      image: "assets/images/services/1.png",
      title2: "20",
      serviceList: ['Style', 'Treanding', 'Modern', 'Casual'],
    ),
    const Service(
      id: 2,
      name: " Facial ",
      image: "assets/images/services/2.png",
      title2: "20",
      serviceList: ['Style', 'Treanding', 'Modern', 'Casual'],
    ),
    const Service(
      id: 3,
      name: "Hair Treatmeant ",
      image: "assets/images/services/3.png",
      title2: "15",
      serviceList: ['Style', 'Treanding', 'Modern', 'Casual'],
    ),
    const Service(
      id: 4,
      name: " Makeup",
      image: "assets/images/services/4.png",
      title2: "30",
      serviceList: ['Style', 'Treanding', 'Modern', 'Casual'],
    ),
    const Service(
      id: 5,
      name: "Spa",
      image: "assets/images/services/5.png",
      title2: "7",
      serviceList: ['Style', 'Treanding', 'Modern', 'Casual'],
    ),
    const Service(
      id: 6,
      name: "Body Massage",
      image: "assets/images/services/6.png",
      title2: "9",
      serviceList: ['Style', 'Treanding', 'Modern', 'Casual'],
    ),
  ];
}

class Slot {
  int id;
  String time;
  bool isAvailable;
  bool? isSelected;

  Slot(
      {required this.id,
      required this.isSelected,
      required this.time,
      required this.isAvailable});
}

class SlotList {
  static final slott = [
    Slot(id: 1, time: '7:30 - 8:30AM', isAvailable: true, isSelected: false),
    Slot(id: 2, time: '8:30 - 9:30AM', isAvailable: false, isSelected: false),
    Slot(id: 3, time: '10:30 - 11:30AM', isAvailable: false, isSelected: false),
    Slot(id: 4, time: '11:30 - 12:30AM', isAvailable: false, isSelected: false),
    Slot(id: 5, time: '12:30 - 01:30PM', isAvailable: true, isSelected: false),
    Slot(id: 6, time: '1:30 - 02:20PM', isAvailable: false, isSelected: false),
    Slot(
      id: 7,
      time: '2:30 - 3:30PM',
      isAvailable: true,
      isSelected: false,
    ),
    Slot(id: 8, time: '3:30 - 4:30PM', isAvailable: false, isSelected: false),
    Slot(id: 9, time: '4:30 - 5:30PM', isAvailable: false, isSelected: false),
    Slot(id: 10, time: '5:30 - 6:30PM', isAvailable: false, isSelected: false),
    Slot(id: 11, time: '6:30 - 7:30PM', isAvailable: true, isSelected: false),
    Slot(id: 12, time: '7:30 - 8:30PM', isAvailable: false, isSelected: false),
  ];
}

class Review {
  final int id;
  final String name;
  final String image;
  final String time;
  final String comment;

  const Review(
      {required this.id,
      required this.name,
      required this.image,
      required this.time,
      required this.comment});
}

class ReviewList {
  // ignore: non_constant_identifier_names
  static final Revieew = [
    const Review(
      id: 1,
      name: 'Jonson Wiliam',
      image: 'assets/images/barber/1.png',
      time: '1',
      comment:
          'Contrary to popular besimp and world class lyrandom text. It has roots',
    ),
    const Review(
      id: 2,
      name: 'Shikha Melaine',
      image: 'assets/images/barber/2.png',
      time: '2',
      comment:
          'Contrary to popular besimp and world class lyrandom text. It has roots',
    ),
    const Review(
      id: 3,
      name: 'Fiza Kubila',
      image: 'assets/images/barber/3.png',
      time: '7',
      comment:
          'Contrary to popular besimp and world class lyrandom text. It has roots',
    ),
  ];
}

class Profilee {
  final int id;
  final String image;
  final String title;
  final String title2;
  final String title3;

  const Profilee({
    required this.id,
    required this.image,
    required this.title,
    required this.title2,
    required this.title3,
  });
}

class ProfileeList {
  static final profiil = [
    const Profilee(
        id: 1,
        image: 'assets/images/search_parlor/1.jpg',
        title: '20% off',
        title2: 'Hair Cut',
        title3: 'Cupon Numbers:123456'),
    const Profilee(
        id: 2,
        image: 'assets/images/search_parlor/2.jpg',
        title: '20% off',
        title2: 'Facial',
        title3: 'Cupon Numbers:741258'),
    const Profilee(
        id: 3,
        image: 'assets/images/search_parlor/3.jpg',
        title: '15% off',
        title2: 'Hair Treatmeant',
        title3: 'Cupon Numbers:852369'),
    const Profilee(
        id: 4,
        image: 'assets/images/search_parlor/4.jpg',
        title: '30% off',
        title2: 'Makup',
        title3: 'Cupon Numbers:789654'),
    const Profilee(
        id: 5,
        image: 'assets/images/search_parlor/1.jpg',
        title: '10% off',
        title2: 'Spa',
        title3: 'Cupon Numbers:369852'),
    const Profilee(
        id: 6,
        image: 'assets/images/search_parlor/2.jpg',
        title: '50% off',
        title2: 'Body Message',
        title3: 'Cupon Numbers:asdcf'),
  ];
}

class ChateMessage {
  final int id;
  final String message;
  final String messageType;

  const ChateMessage({
    required this.id,
    required this.message,
    required this.messageType,
  });
}

class SliderPages {
  String image;
  String title;
  String title2;
  String title3;
  // String title4;

  SliderPages({
    required this.image,
    required this.title,
    required this.title2,
    required this.title3,
    // required this.title4
  });
}

List<SliderPages> SliderView = [
  SliderPages(
    image: 'assets/images/slider/slider1.png',
    title: 'Hair & Care',
    title2: 'Be your own kine of beautiful and',
    title3: 'create new look',
    // title4: 'industry.'
  ),
  SliderPages(
    image: 'assets/images/slider/slider2.png',
    title: 'Haircuts',
    title2: 'Be your own kine of beautiful and',
    title3: 'create new look',
    // title4: 'industry.'
  ),
  SliderPages(
    image: 'assets/images/slider/slider3.png',
    title: 'Professional Makeup',
    title2: 'Be your own kine of beautiful and',
    title3: 'create new look',
    // title4: 'industry.'
  ),
];
