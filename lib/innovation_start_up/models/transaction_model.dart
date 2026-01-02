import 'package:cloud_firestore/cloud_firestore.dart'; // NAYA IMPORT

enum TransactionStatus { completed, pending, failed }

enum PaymentMethod { bankTransfer, upi, card }

class Transaction {
  final String id;
  final String pitchId;
  final String pitchTitle;
  final String studentId;
  final String studentName;
  final String companyId;
  final String companyName;
  final double amount;
  final TransactionStatus status;
  final DateTime timestamp;
  final PaymentMethod paymentMethod;
  final String? agreementUrl;
  final String? notes;

  Transaction({
    required this.id,
    required this.pitchId,
    required this.pitchTitle,
    required this.studentId,
    required this.studentName,
    required this.companyId,
    required this.companyName,
    required this.amount,
    required this.status,
    required this.timestamp,
    required this.paymentMethod,
    this.agreementUrl,
    this.notes,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      id: json['id'],
      pitchId: json['pitchId'],
      pitchTitle: json['pitchTitle'],
      studentId: json['studentId'],
      studentName: json['studentName'],
      companyId: json['companyId'],
      companyName: json['companyName'],
      amount: (json['amount'] ?? 0).toDouble(),
      status: TransactionStatus.values.firstWhere(
        (e) => e.toString() == 'TransactionStatus.${json['status']}',
        orElse: () => TransactionStatus.pending,
      ),
      // --- YEH LINE UPDATE HUI HAI ---
      timestamp: (json['timestamp'] as Timestamp? ?? Timestamp.now()).toDate(),
      // --- END UPDATE ---
      paymentMethod: PaymentMethod.values.firstWhere(
        (e) => e.toString() == 'PaymentMethod.${json['paymentMethod']}',
        orElse: () => PaymentMethod.bankTransfer,
      ),
      agreementUrl: json['agreementUrl'],
      notes: json['notes'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'pitchId': pitchId,
      'pitchTitle': pitchTitle,
      'studentId': studentId,
      'studentName': studentName,
      'companyId': companyId,
      'companyName': companyName,
      'amount': amount,
      'status': status.toString().split('.').last,
      'timestamp':
          FieldValue.serverTimestamp(), // NAYA CHANGE: Server time use karega
      'paymentMethod': paymentMethod.toString().split('.').last,
      'agreementUrl': agreementUrl,
      'notes': notes,
    };
  }
}
