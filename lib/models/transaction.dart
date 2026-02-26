enum TransactionType { send, receive }

class Transaction {
  final String id;
  final String senderId;
  final String receiverId;
  final String receiverPhone;
  final double amount;
  final TransactionType type;
  final String description;
  final DateTime createdAt;
  final String status; // pending, completed, failed

  Transaction({
    required this.id,
    required this.senderId,
    required this.receiverId,
    required this.receiverPhone,
    required this.amount,
    required this.type,
    required this.description,
    required this.createdAt,
    required this.status,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      id: json['id'] ?? '',
      senderId: json['senderId'] ?? '',
      receiverId: json['receiverId'] ?? '',
      receiverPhone: json['receiverPhone'] ?? '',
      amount: (json['amount'] ?? 0.0).toDouble(),
      type: TransactionType.values.firstWhere(
        (e) => e.toString() == 'TransactionType.${json['type']}',
        orElse: () => TransactionType.send,
      ),
      description: json['description'] ?? '',
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
      status: json['status'] ?? 'pending',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'senderId': senderId,
      'receiverId': receiverId,
      'receiverPhone': receiverPhone,
      'amount': amount,
      'type': type.toString().split('.').last,
      'description': description,
      'createdAt': createdAt.toIso8601String(),
      'status': status,
    };
  }

  Transaction copyWith({
    String? id,
    String? senderId,
    String? receiverId,
    String? receiverPhone,
    double? amount,
    TransactionType? type,
    String? description,
    DateTime? createdAt,
    String? status,
  }) {
    return Transaction(
      id: id ?? this.id,
      senderId: senderId ?? this.senderId,
      receiverId: receiverId ?? this.receiverId,
      receiverPhone: receiverPhone ?? this.receiverPhone,
      amount: amount ?? this.amount,
      type: type ?? this.type,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      status: status ?? this.status,
    );
  }
}
