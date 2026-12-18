import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

String fmtNum(num n) => n % 1 == 0 ? n.toInt().toString() : n.toString();


class ProposalData {
  final num price;
  final num hours;
  final DateTime visitDate;
  final TimeOfDay visitTime;

  const ProposalData({
    required this.price,
    required this.hours,
    required this.visitDate,
    required this.visitTime,
  });

  String get priceLabel => '${fmtNum(price)} ج';
  String get hoursLabel => '${fmtNum(hours)} ساعة';

  Map<String, dynamic> toMap() => {
    'price': price,
    'hours': hours,
    'visitDate': Timestamp.fromDate(visitDate),
    'visitTime': '${visitTime.hour}:${visitTime.minute}',
  };

  static ProposalData? fromMap(dynamic raw) {
    if (raw is! Map) return null;
    try {
      final parts = raw['visitTime'].toString().split(':');
      return ProposalData(
        price: raw['price'] as num,
        hours: raw['hours'] as num,
        visitDate: (raw['visitDate'] as Timestamp).toDate(),
        visitTime: TimeOfDay(
          hour: int.parse(parts[0]),
          minute: int.parse(parts[1]),
        ),
      );
    } catch (_) {
      return null;
    }
  }
}
