class LocalPriceList {
  final int id;
  String name;
  double adjustPercent;                 // -5 => 5% kam, +5 => 5% zyada
  Map<String, double> itemPrices;       // itemId -> fixed price (optional)

  LocalPriceList({
    required this.id,
    required this.name,
    this.adjustPercent = 0,
    Map<String, double>? itemPrices,
  }) : itemPrices = itemPrices ?? {};

  factory LocalPriceList.fromJson(Map<String, dynamic> j) => LocalPriceList(
    id: j['id'],
    name: j['name'] ?? '',
    adjustPercent: (j['adjustPercent'] ?? 0).toDouble(),
    itemPrices: (j['itemPrices'] as Map? ?? {}).map(
          (k, v) => MapEntry(k.toString(), (v as num).toDouble()),
    ),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'adjustPercent': adjustPercent,
    'itemPrices': itemPrices,
  };
}