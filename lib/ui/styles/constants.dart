import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ignore_for_file: public_member_api_docs
class AppConstants {
  static const FontStyle textFontStyle = FontStyle.normal;

  static const String displayLargeFontFamily = 'Roboto';
  static const String displayMediumFontFamily = 'Roboto';
  static const String displaySmallFontFamily = 'Roboto';
  static const String headlineMediumFontFamily = 'Roboto';
  static const String headlineSmallFontFamily = 'Roboto';
  static const String titleLargeFontFamily = 'Roboto';
  static const String titleMediumFontFamily = 'Roboto';
  static const String titleSmallFontFamily = 'Roboto';
  static const String body1FontFamily = 'Roboto';
  static const String body2FontFamily = 'Roboto';
  static const String bodySmallFontFamily = 'Roboto';
  static const String labelSmallFontFamily = 'Roboto';
  static const String buttonFontFamily = 'Roboto';
  static const String searchFontFamily = 'Roboto';
  static const String titleFontFamily = 'Roboto';
  static const String gothamRoundedFontFamily = 'Roboto';
  static const String gothamRoundedBookFontFamily = 'Roboto';
  static const String gothamRoundedMediumFontFamily = 'Roboto';
  static const String nunitoFontFamily = 'Roboto';

  static const double displayLargeFontSize = 38;
  static const double displayMediumFontSize = 34;
  static const double displaySmallFontSize = 30;
  static const double headlineMediumFontSize = 24;
  static const double headlineSmallFontSize = 22;
  static const double titleLargeFontSize = 20;
  static const double titleMediumFontSize = 18;
  static const double titleSmallFontSize = 16;
  static const double body1FontSize = 16;
  static const double body2FontSize = 14;
  static const double bodySmallFontSize = 12;
  static const double labelSmallFontSize = 12;
  static const double buttonFontSize = 14;
  static const double appBarTitleFontSize = 30;
  static const double expandedAppBarTitleFontSize = 38;
  static const double hintFontSize = 14;
  static const double labelFontSize = 14;
  static const double bottomNavigationItemFontSize = 11;
  static const double bottomNavigationSelectedItemFontSize = 11;

  static const FontWeight displayLargeFontWeight = FontWeight.w700;
  static const FontWeight displayMediumFontWeight = FontWeight.w700;
  static const FontWeight displaySmallFontWeight = FontWeight.w700;
  static const FontWeight headlineMediumFontWeight = FontWeight.w700;
  static const FontWeight headlineSmallFontWeight = FontWeight.w700;
  static const FontWeight titleLargeFontWeight = FontWeight.w700;
  static const FontWeight titleMediumFontWeight = FontWeight.w700;
  static const FontWeight titleSmallFontWeight = FontWeight.w500;
  static const FontWeight body1FontWeight = FontWeight.w400;
  static const FontWeight body2FontWeight = FontWeight.w400;
  static const FontWeight bodySmallFontWeight = FontWeight.w500;
  static const FontWeight labelSmallFontWeight = FontWeight.w500;
  static const FontWeight buttonFontWeight = FontWeight.w700;
  static const FontWeight appBarTitleFontWeight = FontWeight.w500;
  static const FontWeight searchBarFontWeight = FontWeight.w700;

  static const Brightness defaultBrightness = Brightness.light;

  static const double borderWidth = 1.0;
  static const double inputBorderWidth = 1.0;

  static const BorderStyle borderStyle = BorderStyle.solid;

  static const Radius defaultBorderRadius = Radius.circular(0);
  static final BorderRadius buttonBorderRadius = BorderRadius.circular(0);
  static final BorderRadius chipBorderRadius = BorderRadius.circular(0);
  static final BorderRadius fabBorderRadius = BorderRadius.circular(0);
  static final BorderRadius cardBorderRadius = BorderRadius.circular(0);
  static final BorderRadius dialogBorderRadius = BorderRadius.circular(20);
  static final BorderRadius drawerBorderRadius = BorderRadius.circular(0);
  static final BorderRadius drawerRightBorderRadius = BorderRadius.circular(0);
  static final BorderRadius drawerBottomBorderRadius = BorderRadius.circular(0);
  static final BorderRadius modalBorderRadius = BorderRadius.circular(0);

  static const Radius textfieldUnderlineBorderRadius = Radius.circular(12);
  static const Radius textfieldOutlineBorderRadius = Radius.circular(0);
  static final InputBorder textfieldOutlineShapeBorder = OutlineInputBorder(
    borderSide: BorderSide(color: Color(0xFF0E6C93), width: inputBorderWidth),
    borderRadius: const BorderRadius.all(textfieldOutlineBorderRadius),
  );
  static final InputBorder textfieldUnderlineShapeBorder = UnderlineInputBorder(
    borderSide: BorderSide(color: Color(0xFF0E6C93), width: inputBorderWidth),
    borderRadius: const BorderRadius.vertical(
      top: textfieldUnderlineBorderRadius,
    ),
  );
  static const EdgeInsetsGeometry textfieldUnderlineContentPadding =
      EdgeInsets.all(16);
  static const EdgeInsetsGeometry textfieldOutlineContentPadding =
      EdgeInsets.symmetric(horizontal: 20, vertical: 20);

  static const ShapeBorder defaultShapeBorder = RoundedRectangleBorder(
    side: BorderSide(color: Colors.transparent, width: 0),
    borderRadius: BorderRadius.all(defaultBorderRadius),
  );
  static final ShapeBorder chipShapeBorder = RoundedRectangleBorder(
    side: const BorderSide(color: Colors.transparent, width: 0),
    borderRadius: chipBorderRadius,
  );
  static final ShapeBorder fabShapeBorder = RoundedRectangleBorder(
    side: const BorderSide(color: Colors.transparent, width: 0),
    borderRadius: fabBorderRadius,
  );
  static final ShapeBorder cardShapeBorder = RoundedRectangleBorder(
    side: const BorderSide(color: Colors.transparent, width: 0),
    borderRadius: cardBorderRadius,
  );
  static final ShapeBorder dialogShapeBorder = RoundedRectangleBorder(
    side: const BorderSide(color: Colors.transparent, width: 0),
    borderRadius: dialogBorderRadius,
  );
  static final ShapeBorder drawerShapeBorder = RoundedRectangleBorder(
    side: const BorderSide(color: Colors.transparent, width: 0),
    borderRadius: drawerBorderRadius,
  );
  static final ShapeBorder drawerBottomShapeBorder = RoundedRectangleBorder(
    side: const BorderSide(color: Colors.transparent, width: 0),
    borderRadius: drawerBottomBorderRadius,
  );
  static final ShapeBorder drawerRightShapeBorder = RoundedRectangleBorder(
    side: const BorderSide(color: Colors.transparent, width: 0),
    borderRadius: drawerRightBorderRadius,
  );
  static final ShapeBorder modalShapeBorder = RoundedRectangleBorder(
    side: const BorderSide(color: Colors.transparent, width: 0),
    borderRadius: modalBorderRadius,
  );

  static const double spacingSmall = 8.0;
  static const double spacingXSmall = 4.0;
  static const double spacingMedium = 12.0;
  static const double spacing = 16.0;
  static const double spacingLarge = 20.0;
  static const double spacingXLarge = 24.0;

  static const double iconSize = 24.0;

  static const double modalElevation = 4;
  static const double buttonElevation = 0;
  static const double fabElevation = 4;

  static const SystemUiMode systemUiMode = SystemUiMode.edgeToEdge;
}
