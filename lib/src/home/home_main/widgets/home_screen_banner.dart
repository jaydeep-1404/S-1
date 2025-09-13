import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';

class HorizontalCardPager extends StatefulWidget {
  final List<Widget> cards;
  final double height;
  final EdgeInsetsGeometry cardMargin;
  final Widget Function(int currentIndex, int totalCount)? indicatorBuilder;

  const HorizontalCardPager({
    Key? key,
    required this.cards,
    this.height = 300,
    this.cardMargin = const EdgeInsets.symmetric(horizontal: 0),
    this.indicatorBuilder,
  }) : super(key: key);

  @override
  State<HorizontalCardPager> createState() => _HorizontalCardPagerState();
}

class _HorizontalCardPagerState extends State<HorizontalCardPager> {
  late final PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 1.0);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: widget.height,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.h),
      ),
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: widget.cards.length,
            onPageChanged: (index) {
              setState(() {
                _currentPage = index;
              });
            },
            itemBuilder: (context, index) {
              return Container(
                margin: widget.cardMargin,
                child: widget.cards[index],
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16.h),
                ),
              );
            },
          ),
          if (widget.cards.length > 1)
            Positioned(
              bottom: 16.h,
              left: 20.h,
              child: widget.indicatorBuilder != null
                  ? widget.indicatorBuilder!(_currentPage, widget.cards.length)
                  : _defaultIndicator(),
            ),
        ],
      ),
    );
  }

  Widget _defaultIndicator() {
    return Row(
      children: List.generate(widget.cards.length, (index) {
        final isActive = _currentPage == index;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: EdgeInsets.symmetric(horizontal: 2.h),
          width: isActive ? 15.h : 5.h,
          height: 5.h,
          decoration: BoxDecoration(
            color: isActive
                ? appTheme.colorFF2C3E50
                : appTheme.colorFF2C3E50.withOpacity(0.26),
            borderRadius: BorderRadius.circular(4.h),
          ),
        );
      }),
    );
  }
}
