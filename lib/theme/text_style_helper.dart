import 'package:flutter/material.dart';
import '../core/app_export.dart';

/// A helper class for managing text styles in the application
class TextStyleHelper {
  static TextStyleHelper? _instance;

  TextStyleHelper._();

  static TextStyleHelper get instance {
    _instance ??= TextStyleHelper._();
    return _instance!;
  }

  // Display Styles
  // Large text styles for headings and display text

  TextStyle get display40ExtraBold => TextStyle(
        fontSize: 40.fSize,
        fontWeight: FontWeight.w800,
      );

  // Title Styles
  // Medium text styles for titles and subtitles

  TextStyle get title20RegularRoboto => TextStyle(
        fontSize: 20.fSize,
        fontWeight: FontWeight.w400,
        fontFamily: 'Roboto',
      );

  TextStyle get title20MediumRoboto => TextStyle(
        fontSize: 20.fSize,
        fontWeight: FontWeight.w500,
        fontFamily: 'Roboto',
      );

  TextStyle get title20Medium => TextStyle(
        fontSize: 20.fSize,
        fontWeight: FontWeight.w500,
      );

  TextStyle get title20SemiBold => TextStyle(
        fontSize: 20.fSize,
        fontWeight: FontWeight.w600,
      );

  TextStyle get title18SemiBold => TextStyle(
        fontSize: 18.fSize,
        fontWeight: FontWeight.w600,
        color: appTheme.whiteCustom,
      );

  TextStyle get title18Medium => TextStyle(
        fontSize: 18.fSize,
        fontWeight: FontWeight.w500,
      );

  TextStyle get title18Bold => TextStyle(
        fontSize: 18.fSize,
        fontWeight: FontWeight.w700,
        color: appTheme.whiteCustom,
      );

  TextStyle get title16SemiBold => TextStyle(
        fontSize: 16.fSize,
        fontWeight: FontWeight.w600,
        color: appTheme.whiteCustom,
      );

  TextStyle get title16SemiBoldRoboto => TextStyle(
        fontSize: 16.fSize,
        fontWeight: FontWeight.w600,
        fontFamily: 'Roboto',
      );

  TextStyle get title16Medium => TextStyle(
        fontSize: 16.fSize,
        fontWeight: FontWeight.w500,
      );

  TextStyle get title16Regular => TextStyle(
        fontSize: 16.fSize,
        fontWeight: FontWeight.w400,
        color: appTheme.whiteCustom,
      );

  TextStyle get title16Bold => TextStyle(
        fontSize: 16.fSize,
        fontWeight: FontWeight.w700,
        color: appTheme.blackCustom,
      );

  // Body Styles
  // Standard text styles for body content

  TextStyle get body18 => TextStyle(
        fontSize: 18.fSize,
      );

  TextStyle get body16SemiBold => TextStyle(
        fontSize: 16.fSize,
        fontWeight: FontWeight.w600,
      );

  TextStyle get body16 => TextStyle(
        fontSize: 16.fSize,
      );

  TextStyle get body15 => TextStyle(
        fontSize: 15.fSize,
      );

  TextStyle get body14Regular => TextStyle(
        fontSize: 14.fSize,
        fontWeight: FontWeight.w400,
        color: appTheme.colorFF4B5563,
      );

  TextStyle get body14RegularRoboto => TextStyle(
        fontSize: 14.fSize,
        fontWeight: FontWeight.w400,
        fontFamily: 'Roboto',
      );

  TextStyle get body14SemiBold => TextStyle(
        fontSize: 14.fSize,
        fontWeight: FontWeight.w600,
        color: appTheme.colorFF2C3E50,
      );

  TextStyle get body14SemiBoldRoboto => TextStyle(
        fontSize: 14.fSize,
        fontWeight: FontWeight.w600,
        fontFamily: 'Roboto',
      );

  TextStyle get body14Medium => TextStyle(
        fontSize: 14.fSize,
        fontWeight: FontWeight.w500,
        color: appTheme.colorFF4B5563,
      );

  TextStyle get body14MediumRoboto => TextStyle(
        fontSize: 14.fSize,
        fontWeight: FontWeight.w500,
        fontFamily: 'Roboto',
      );

  TextStyle get body14 => TextStyle(
        fontSize: 14.fSize,
      );

  TextStyle get body12Medium => TextStyle(
        fontSize: 12.fSize,
        fontWeight: FontWeight.w500,
        color: appTheme.whiteCustom,
      );

  TextStyle get body12Regular => TextStyle(
        fontSize: 12.fSize,
        fontWeight: FontWeight.w400,
      );

  TextStyle get body12RegularRoboto => TextStyle(
        fontSize: 12.fSize,
        fontWeight: FontWeight.w400,
        fontFamily: 'Roboto',
      );

  TextStyle get body12 => TextStyle(
        fontSize: 12.fSize,
      );

  TextStyle get title24Bold => TextStyle(
    fontSize: 24.fSize,
    fontWeight: FontWeight.w700,
  );

  TextStyle get heading18 => TextStyle(
    fontSize: 18.fSize,
    fontWeight: FontWeight.w700, // or w600 based on your design
    color: appTheme.colorFF2C3E50,
  );


  // Other Styles
  // Miscellaneous text styles without specified font size

  TextStyle get bodyRegular => TextStyle(
        fontWeight: FontWeight.w400,
      );

  TextStyle get bodyTextRoboto => TextStyle(
        fontFamily: 'Roboto',
      );
}
