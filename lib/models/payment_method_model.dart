class PaymentMethodModel {
  final String id;
  final String cardHolderName;
  final String cardNumberLast4;
  final String expiryDate;
  final String cardType; // e.g., 'VISA', 'MASTERCARD'
  final bool isDefault;

  PaymentMethodModel({
    required this.id,
    required this.cardHolderName,
    required this.cardNumberLast4,
    required this.expiryDate,
    required this.cardType,
    this.isDefault = false,
  });

  factory PaymentMethodModel.fromMap(Map<String, dynamic> map, String id) {
    return PaymentMethodModel(
      id: id,
      cardHolderName: map['cardHolderName'] ?? '',
      cardNumberLast4: map['cardNumberLast4'] ?? '',
      expiryDate: map['expiryDate'] ?? '',
      cardType: map['cardType'] ?? 'VISA',
      isDefault: map['isDefault'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'cardHolderName': cardHolderName,
      'cardNumberLast4': cardNumberLast4,
      'expiryDate': expiryDate,
      'cardType': cardType,
      'isDefault': isDefault,
    };
  }
}
