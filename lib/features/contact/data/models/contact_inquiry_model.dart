import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

import '../../domain/entities/contact_inquiry_entity.dart';

/// Firestore serialization model for [ContactInquiryEntity].
class ContactInquiryModel extends ContactInquiryEntity {
  const ContactInquiryModel({
    required super.name,
    required super.email,
    required super.subject,
    required super.message,
  });

  factory ContactInquiryModel.fromEntity(ContactInquiryEntity entity) {
    return ContactInquiryModel(
      name: entity.name,
      email: entity.email,
      subject: entity.subject,
      message: entity.message,
    );
  }

  Map<String, dynamic> toFirestoreJson() {
    return <String, dynamic>{
      'name': name,
      'email': email,
      'subject': subject,
      'message': message,
      'platform': kIsWeb ? 'web' : defaultTargetPlatform.name,
      'source': 'ajith_dev_portfolio',
      'createdAt': FieldValue.serverTimestamp(),
    };
  }
}
