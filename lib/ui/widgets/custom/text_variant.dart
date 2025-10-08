import 'package:flutter/material.dart';
import 'package:wardrobe_flutter/ui/styles/constants.dart';

// ignore_for_file: public_member_api_docs

enum TextVariantType {
  displayLarge,
  displayMedium,
  displaySmall,
  headlineMedium,
  headlineSmall,
  titleLarge,
  titleMedium,
  titleSmall,
  body1,
  body2,
  bodySmall,
  labelSmall,
  labelLarge,
  custom,
  appBarTitle,
}

class TextVariant extends StatelessWidget {
  const TextVariant(
    this.data, {
    super.key,
    this.variantType = TextVariantType.body2,
    this.textKey,
    this.maxLines,
    this.overflow,
    this.softWrap,
    this.style,
    this.semanticsLabel,
    this.textAlign,
    this.textDirection,
    this.textScaleFactor,
    this.textWidthBasis,
    this.textHeightBehavior,
    this.color,
    this.fontSize,
    this.fontWeight,
    this.fontStyle,
    this.textStyle,
  });

  /// text
  final String data;

  /// TextVariantType
  final TextVariantType variantType;

  /// text color
  final Color? color;

  /// font size
  final double? fontSize;

  /// font weight
  final FontWeight? fontWeight;

  ///inner text key
  final Key? textKey;

  /// max lines
  final int? maxLines;

  /// text overflow
  final TextOverflow? overflow;

  /// softwrap
  final bool? softWrap;

  /// style
  final TextStyle? style;

  /// semantics label for accessibility
  final String? semanticsLabel;

  /// text align
  final TextAlign? textAlign;

  /// text direction
  final TextDirection? textDirection;

  /// textScaleFactor
  final double? textScaleFactor;

  /// textWidthBasis
  final TextWidthBasis? textWidthBasis;

  /// textHeightBehavior
  final TextHeightBehavior? textHeightBehavior;

  /// fontStyle
  final FontStyle? fontStyle;

  /// textStyle
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    return Text(
      data,
      key: textKey,
      maxLines: maxLines,
      overflow: overflow,
      softWrap: softWrap,
      style: textStyle ?? _getTextStyle(context),
      semanticsLabel: semanticsLabel,
      textAlign: textAlign,
      textDirection: textDirection,
      textScaler: textScaleFactor != null
          ? TextScaler.linear(textScaleFactor!)
          : TextScaler.linear(1.0),
      textWidthBasis: textWidthBasis,
      textHeightBehavior: textHeightBehavior,
    );
  }

  TextStyle _getTextStyle(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    TextStyle textStyle = textTheme.bodyMedium!;
    switch (variantType) {
      case TextVariantType.displayLarge:
        textStyle = textTheme.displayLarge!;
        break;
      case TextVariantType.displayMedium:
        textStyle = textTheme.displayMedium!;
        break;
      case TextVariantType.appBarTitle:
      case TextVariantType.displaySmall:
        textStyle = textTheme.displaySmall!;
        break;
      case TextVariantType.headlineMedium:
        textStyle = textTheme.headlineMedium!;
        break;
      case TextVariantType.headlineSmall:
        textStyle = textTheme.headlineSmall!;
        break;
      case TextVariantType.titleLarge:
        textStyle = textTheme.titleLarge!;
        break;
      case TextVariantType.titleMedium:
        textStyle = textTheme.titleMedium!;
        break;
      case TextVariantType.titleSmall:
        textStyle = textTheme.titleSmall!;
        break;
      case TextVariantType.body1:
        textStyle = textTheme.bodyLarge!;
        break;
      case TextVariantType.body2:
        textStyle = textTheme.bodyMedium!;
        break;
      case TextVariantType.labelLarge:
        textStyle = textTheme.labelLarge!;
        break;
      case TextVariantType.bodySmall:
        textStyle = textTheme.bodySmall!;
        break;
      case TextVariantType.labelSmall:
        textStyle = textTheme.labelSmall!;
        break;
      case TextVariantType.custom:
        textStyle = style ?? textTheme.bodyMedium!;
        break;
    }

    if (color != null) {
      textStyle = textStyle.copyWith(color: color);
    }

    if (fontSize != null) {
      textStyle = textStyle.copyWith(fontSize: fontSize);
    }

    if (fontWeight != null) {
      textStyle = textStyle.copyWith(fontWeight: fontWeight);
    }

    if (fontStyle != null) {
      textStyle = textStyle.copyWith(fontStyle: fontStyle);
    }

    if (variantType == TextVariantType.appBarTitle) {
      textStyle = textStyle.copyWith(
        fontSize: AppConstants.appBarTitleFontSize,
        fontWeight: AppConstants.appBarTitleFontWeight,
      );
    }

    return textStyle;
  }
}
