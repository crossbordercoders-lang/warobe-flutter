import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart' show Color, Colors;

///
/// Here you must have all helpers function
/// NOT depending of the context (BuildContext)
///
class UtilsHelper {
  ///
  /// Get random [Color]
  ///
  static Color get randomColor =>
      Color((Random().nextDouble() * 0xFFFFFF).toInt()).withValues(alpha: 1.0);

  ///
  /// Convert [hexColorStr] to `Color`
  ///
  static Color colorFromHex(
    String? hexColorStr, {
    String alpha = 'FF',
    Color defaultColor = Colors.white,
  }) {
    if (hexColorStr == null) return defaultColor;
    String hexColor = hexColorStr;
    hexColor = hexColor.toUpperCase().replaceAll('#', '');
    if (hexColor.length == 6) {
      hexColor = alpha + hexColor;
    }

    return Color(int.parse(hexColor, radix: 16));
  }

  ///
  /// Get web page url
  ///
  static String? getPageUrlPath() {
    return '';
    // return getUrlPath();
  }

  ///
  /// Hash string using sha256 algo
  ///
  static String hashString(String str) {
    final List<int> bytes = utf8.encode(str);
    return sha256.convert(bytes).toString();
  }

  ///
  /// Join array
  ///
  static String joinArray(List<dynamic> array, {String glue = ' '}) {
    return array
        .where(
          (dynamic element) => element != null && element.toString().isNotEmpty,
        )
        .join(glue);
  }

  ///
  /// Update web page title
  ///
  static void updatePageTitle(String title) {
    // updateWebTitle('$title | ${Application().parameters.appName!}');
  }

  ///
  /// Get paragraph html content from biography of author
  ///
  // static String? getParsedParagraphContent(String? htmlData) {
  //   if (htmlData != null && htmlData.isNotEmpty) {
  //     try {
  //       dom.Document document = htmlParser.parse(htmlData);
  //       List<dom.Element> elements = document.getElementsByTagName('p');
  //       String parsedHtmlContent = '<p>';
  //       for (int i = 0; i < elements.length; i++) {
  //         if (i != (elements.length - 1)) {
  //           parsedHtmlContent =
  //               parsedHtmlContent + elements[i].innerHtml + '<br>';
  //         } else {
  //           parsedHtmlContent = parsedHtmlContent + elements[i].innerHtml;
  //         }
  //       }
  //       parsedHtmlContent = parsedHtmlContent + '<p>';
  //       return parsedHtmlContent;
  //     } catch (e) {
  //       debugPrint(e.toString());
  //     }
  //   }
  //   return null;
  // }

  ///
  /// Update web page url
  ///
  static void updatePageUrl(String path) {
    // updateWebUrl(path);
  }

  ///
  /// [parseDuration]
  ///
  static Duration parseDuration(String seconds) {
    try {
      return Duration(seconds: int.parse(seconds));
    } catch (_) {
      return Duration.zero;
    }
  }

  ///
  /// Date to display from string
  ///
  static String? getFormattedDate({DateTime? date, String? separator}) {
    try {
      if (date == null) return '';
      String day = date.day.toString();
      String month = date.month.toString();
      String year = date.year.toString();
      if (day.length < 2) {
        day = '0${date.day}';
      }
      if (month.length < 2) {
        month = '0${date.month}';
      }
      if (year.length == 2) {
        String splitYear = DateTime.now().year.toString().substring(0, 2);
        year = '$splitYear$year';
      }
      return '$day$separator$month$separator$year';
    } catch (_) {
      return '';
    }
  }
}
