import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:final_project/models/proposal_model.dart';

class ServiceRequestModel {
  final String id;
  final String technician_id;
  final String problemDescription;

  final String governorate;
  final String city;
  final String address;

  final DateTime visitDate;
  final TimeOfDay visitTime;

  final String status;
  final Timestamp createdAt;
  final int requestNumber;

  final String clientId;
  final String clientName;
  final String technicianName;
  final int? rating;
  final String review;
  final ProposalData? proposal;
  final num? agreedPrice;

  ServiceRequestModel({
    required this.id,
    required this.technician_id,
    required this.problemDescription,
    required this.governorate,
    required this.city,
    required this.address,
    required this.visitDate,
    required this.visitTime,
    required this.status,
    required this.createdAt,
    required this.requestNumber,
    this.clientId = '',
    this.clientName = '',
    this.technicianName = '',
    this.rating,
    this.review = '',
    this.proposal,
    this.agreedPrice,
  });

  Map<String, dynamic> toMap() {
    return {
      'technician_id': technician_id,
      'problemDescription': problemDescription,
      'governorate': governorate,
      'city': city,
      'address': address,
      'visitDate': Timestamp.fromDate(visitDate),
      'visitTime': '${visitTime.hour}:${visitTime.minute}',
      'status': status,
      'createdAt': createdAt,
      'requestNumber': requestNumber,
      'clientName': clientName,
      'technicianName': technicianName,
    };
  }

  static ServiceRequestModel fromMap(Map<String, dynamic> map, String id) {
    return ServiceRequestModel(
      id: id,
      technician_id: map['technician_id'] ?? '',
      problemDescription: map['problemDescription'] ?? '',
      governorate: map['governorate'] ?? '',
      city: map['city'] ?? '',
      address: map['address'] ?? '',
      visitDate: (map['visitDate'] as Timestamp).toDate(),
      visitTime: TimeOfDay(
        hour: int.parse(map['visitTime'].toString().split(':')[0]),
        minute: int.parse(map['visitTime'].toString().split(':')[1]),
      ),
      status: map['status'] ?? 'pending',
      createdAt: map['createdAt'] ?? Timestamp.now(),
      requestNumber: map['requestNumber'] ?? 0,
      clientId: map['client_id'] ?? '',
      clientName: map['clientName'] ?? '',
      technicianName: map['technicianName'] ?? '',
      rating: map['rating'] as int?,
      review: map['review'] ?? '',
      proposal: ProposalData.fromMap(map['proposal']),
      agreedPrice: map['agreedPrice'] as num?,
    );
  }
}
