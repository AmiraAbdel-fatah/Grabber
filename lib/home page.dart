import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  final List<String> imgList = [
    'assets/images/Slider 1.png',
    'assets/images/Slider 2.png',
    'assets/images/Slider 3.png',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        //  leading: Icon(Icons.delivery_dining_outlined,size: 24,),
        title: Row(
          children: [
            Icon(Icons.delivery_dining_outlined, size: 24),
            SizedBox(width: 10),
            Text(
              '61 Hopper street..',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            Icon(Icons.keyboard_arrow_down_outlined, size: 24),
          ],
        ),
        actions: [Icon(Icons.shopping_cart_outlined, size: 24)],
      ),
      body: Column(
        children: [
          CarouselSlider(
            items:
                imgList
                    .map(
                      (item) => Container(
                        child: Center(
                          child: Image.asset(
                            item,
                            fit: BoxFit.cover,
                            width: 300,
                          ),
                        ),
                      ),
                    )
                    .toList(),
            options: CarouselOptions(
              autoPlay: true,
              height: 220,
              autoPlayInterval: Duration(seconds: 4),
              enableInfiniteScroll: true,
              scrollDirection: Axis.horizontal,
              enlargeCenterPage: true,
              viewportFraction: .77,
            ),
          ),
        ],
      ),
    );
  }
}
