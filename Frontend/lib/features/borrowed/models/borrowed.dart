class Borrowed {
  final int id;
  final String title;
  final String author;
  final DateTime borrowDate;
  final DateTime dueDate;
  final DateTime? returnDate; // null tant que le livre n'est pas rendu
  final String status;

  const Borrowed({
    required this.id,
    required this.title,
    required this.author,
    required this.borrowDate,
    required this.dueDate,
    this.returnDate,
    required this.status,
  });

  factory Borrowed.fromJson(Map<String, dynamic> json) => Borrowed(
    id: json['id'] as int,
    title: json['title'] as String,
    author: json['author'] as String,
    borrowDate: DateTime.parse(json['borrowDate'] as String),
    dueDate: DateTime.parse(json['dueDate'] as String),
    returnDate: json['returnDate'] == null
        ? null
        : DateTime.parse(json['returnDate'] as String),
    status: json['status'] as String,
  );

  /// Corps attendu par POST et PUT /api/borrowed (dates au format AAAA-MM-JJ).
  static Map<String, dynamic> toRequest({
    required String title,
    required String author,
    required DateTime borrowDate,
    required DateTime dueDate,
  }) =>
      {
        'title': title,
        'author': author,
        'borrowDate': _date(borrowDate),
        'dueDate': _date(dueDate),
      };

  static String _date(DateTime d) => d.toIso8601String().substring(0, 10);

  bool get isReturned => returnDate != null;

  bool get isLate =>
      !isReturned && dueDate.isBefore(DateTime.now().subtract(const Duration(days: 1)));
}
