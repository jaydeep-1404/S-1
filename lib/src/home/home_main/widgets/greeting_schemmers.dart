import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/widgets/schimmer.dart';

class GreetingShimmerCustomer extends StatelessWidget {
  const GreetingShimmerCustomer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16),
      margin: EdgeInsets.only(top: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Left side (Greeting + Username)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ShimmerLine(
                width: 100,
                height: 20,
                borderRadius: 6,
              ),
              SizedBox(height: 8),
              ShimmerLine(
                width: 80,
                height: 14,
                borderRadius: 6,
              ),
            ],
          ),

          /// Right side (Temperature + Weather Icon + Location)
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                children: [
                  ShimmerLine(
                    width: 40,
                    height: 18,
                    borderRadius: 6,
                  ),
                  SizedBox(width: 6),
                  ShimmerCircle(size: 20),
                ],
              ),
              SizedBox(height: 8),
              ShimmerLine(
                width: 100,
                height: 14,
                borderRadius: 6,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class GreetingShimmerAgent extends StatelessWidget {
  const GreetingShimmerAgent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16),
      margin: EdgeInsets.only(top: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          /// Left side (Hello + Location + Temperature + Icon)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// "Hello User"
              ShimmerLine(
                width: 140,
                height: 20,
                borderRadius: 6,
              ),
              SizedBox(height: 8),

              /// Location + Temperature + Weather Icon
              Row(
                children: [
                  ShimmerLine(
                    width: 80,
                    height: 14,
                    borderRadius: 6,
                  ),
                  SizedBox(width: 8),
                  ShimmerLine(
                    width: 40,
                    height: 18,
                    borderRadius: 6,
                  ),
                  SizedBox(width: 6),
                  ShimmerCircle(size: 20),
                ],
              ),
            ],
          ),

          /// Right side (Notification Bell)
          ShimmerCircle(size: 24),
        ],
      ),
    );
  }
}