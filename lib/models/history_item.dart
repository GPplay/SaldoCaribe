class HistoryItem {
  final String cardNumber;
  final String balance;
  final String date;
  final String queryType;

  HistoryItem({
    required this.cardNumber,
    required this.balance,
    required this.date,
    required this.queryType,
  });

  factory HistoryItem.fromJson(Map<String, dynamic> json) {
    return HistoryItem(
      cardNumber: json['cardNumber'] ?? '',
      balance: json['balance'] ?? '',
      date: json['date'] ?? '',
      queryType: json['queryType'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'cardNumber': cardNumber,
      'balance': balance,
      'date': date,
      'queryType': queryType,
    };
  }
}