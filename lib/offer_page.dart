import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart' as cs;

class OfferPage extends StatelessWidget {
  const OfferPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200, 
      width: double.infinity,
      child: cs.CarouselSlider(
        items: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Slide 1'),
              const SizedBox(height: 10),
              Image.asset("assets/1.jpg", height: 120, fit: BoxFit.cover),
            ],
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Slide 2'),
              const SizedBox(height: 10),
              Image.asset("assets/2.jpg", height: 120, fit: BoxFit.cover),
            ],
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Slide 3'),
              const SizedBox(height: 10),
              Image.asset("assets/3.jpg", height: 120, fit: BoxFit.cover),
            ],
          ),
        ],
        options:  cs.CarouselOptions(
          height: 150, // optional, mostly for internal calculations
          autoPlay: true,
          viewportFraction: 1.0,
        ),
      ),
    );
  }
}
