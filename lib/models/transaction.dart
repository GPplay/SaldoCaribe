class Transaction {
  final String date;
  final String name;
  final String station;
  final int amount; // Amount in cents
  final int resultingBalance; // Balance in cents

  Transaction({
    required this.date,
    required this.name,
    required this.station,
    required this.amount,
    required this.resultingBalance,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      date: json['date'] ?? '',
      name: json['name'] ?? '',
      station: json['station'] ?? '',
      amount: json['amount'] ?? 0,
      resultingBalance: json['resultingBalance'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'date': date,
      'name': name,
      'station': station,
      'amount': amount,
      'resultingBalance': resultingBalance,
    };
  }
}