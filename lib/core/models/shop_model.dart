
import 'dart:convert';

import 'package:flutter/rendering.dart';

class ShopModel {
  final String id;
  final String name;
  final String? phone;
  final String? countryCode;
  final CurrencyModel? currency;

  const ShopModel({
    required this.id,
    required this.name,
    this.phone,
    this.countryCode,
    this.currency,
  });

  factory ShopModel.fromMap(Map<String, dynamic> map) {
    final currencyData = jsonDecode(map['currency']);
    debugPrint(currencyData);
    return ShopModel(
      id: map['id'] as String,
      name: map['name'] as String,
      phone: map['phone'] as String?,
      countryCode: map['countryCode'] as String?,
      currency: currencyData is Map
          ? CurrencyModel.fromJson(
              Map<String, dynamic>.from(currencyData),
            )
          : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'countryCode': countryCode,
      'currency': currency?.toJson(),
    };
  }
}


class CurrencyModel {
  final String code;
  final String name;
  final String symbol;
  final int number;
  final String flag;
  final int decimalDigits;
  final String namePlural;
  final bool symbolOnLeft;
  final String decimalSeparator;
  final String thousandsSeparator;
  final bool spaceBetweenAmountAndSymbol;

  const CurrencyModel({
    required this.code,
    required this.name,
    required this.symbol,
    required this.number,
    required this.flag,
    required this.decimalDigits,
    required this.namePlural,
    required this.symbolOnLeft,
    required this.decimalSeparator,
    required this.thousandsSeparator,
    required this.spaceBetweenAmountAndSymbol,
  });

  /// Default currency for Sohoj Hishab.
  static const bdt = CurrencyModel(
    code: 'BDT',
    name: 'Bangladeshi Taka',
    symbol: '৳',
    number: 50,
    flag: 'BDT',
    decimalDigits: 2,
    namePlural: 'Bangladeshi takas',
    symbolOnLeft: false,
    decimalSeparator: '.',
    thousandsSeparator: ',',
    spaceBetweenAmountAndSymbol: true,
  );

  factory CurrencyModel.fromJson(Map<String, dynamic> json) {
    return CurrencyModel(
      code: json['code'] as String,
      name: json['name'] as String,
      symbol: json['symbol'] as String,
      number: json['number'] as int,
      flag: json['flag'] as String,
      decimalDigits: json['decimal_digits'] as int,
      namePlural: json['name_plural'] as String,
      symbolOnLeft: json['symbol_on_left'] as bool,
      decimalSeparator: json['decimal_separator'] as String,
      thousandsSeparator: json['thousands_separator'] as String,
      spaceBetweenAmountAndSymbol:
          json['space_between_amount_and_symbol'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'name': name,
      'symbol': symbol,
      'number': number,
      'flag': flag,
      'decimal_digits': decimalDigits,
      'name_plural': namePlural,
      'symbol_on_left': symbolOnLeft,
      'decimal_separator': decimalSeparator,
      'thousands_separator': thousandsSeparator,
      'space_between_amount_and_symbol':
          spaceBetweenAmountAndSymbol,
    };
  }
}
