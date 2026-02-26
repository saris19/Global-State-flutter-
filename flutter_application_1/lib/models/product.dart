class Book {
  final int id;
  final String title;
  final String author;
  final String description;
  final bool isAvailable;

  Book({
    required this.id,
    required this.title,
    required this.author,
    required this.description,
    this.isAvailable = true,
  });
}
