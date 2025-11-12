import 'package:e_commerce/utils/constans/AppColors/appcolors.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<String> _carouselImages = [
    "one.png",
    "two.png",
    "three.png",
    "four.png",
    "five.png",
    "six.png",
    "seven.png",
    "eight.png",
    "nine.png",
    "ten.png",
  ];
  var _dotposition = 0;

  TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.only(left: 20.w, right: 20.w),
                child: Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 50.h,
                        child: TextFormField(
                          controller: _searchController,
                          decoration: InputDecoration(
                            hintText: "Search products here",
                            hintStyle: TextStyle(fontSize: 15.sp),
                            fillColor: Colors.white,
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.all(
                                Radius.circular(0),
                              ),
                              borderSide: BorderSide(color: Colors.blue),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.all(
                                Radius.circular(0),
                              ),
                              borderSide: BorderSide(color: Colors.grey),
                            ),
                          ),
                        ),
                      ),
                    ),
                    GestureDetector(
                      child: Container(
                        height: 50.h,
                        width: 50.h,
                        color: AppColors.dep_orange,
                        child: Center(
                          child: Icon(Icons.search, color: Colors.white),
                        ),
                      ),
                      onTap: () {},
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10.h),
              AspectRatio(
                aspectRatio: 2.5,
                child: CarouselSlider(
                  items: _carouselImages
                      .map(
                        (items) => Padding(
                          padding: EdgeInsets.only(left: 3.w, right: 3.w),
                          child: Container(
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage("assets/$items"),
                                fit: BoxFit.fitWidth,
                              ),
                            ),
                          ),
                        ),
                      )
                      .toList(),
                  options: CarouselOptions(
                    autoPlay: false,
                    enlargeCenterPage: true,
                    viewportFraction: 0.8,
                    enlargeStrategy: CenterPageEnlargeStrategy.height,
                    onPageChanged: (val, carouselPageChangedReason) {
                      setState(() {
                        _dotposition = val;
                      });
                    },
                  ),
                ),
              ),
              SizedBox(height: 10.h),
              DotsIndicator(
                dotsCount: _carouselImages.isEmpty ? 1 : _carouselImages.length,
                position: _dotposition.toDouble(),
                decorator: DotsDecorator(
                  activeColor: AppColors.dep_orange,
                  color: AppColors.dep_orange.withOpacity(.5),
                  spacing: EdgeInsets.all(2.w),
                  activeSize: Size(10.w, 10.w),
                  size: Size(8.w, 8.w),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
