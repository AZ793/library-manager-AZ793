import 'dart:async';
import 'dart:io';

// Base class for library items
abstract class LibraryItem {
  String title;
  int year;
  double price;

  LibraryItem(this.title, this.year, this.price);

  void display();
}

// Book model extending LibraryItem
class Book extends LibraryItem {
  String author;

  Book(String title, int year, double price, this.author)
    : super(title, year, price);

  @override
  void display() {
    print(
      'Book: "$title", Year: $year, Author: $author, Price: \$${price.toStringAsFixed(2)}',
    );
  }
}

// Magazine model extending LibraryItem
class Magazine extends LibraryItem {
  int issueNumber;

  Magazine(String title, int year, double price, this.issueNumber)
    : super(title, year, price);

  @override
  void display() {
    print(
      'Magazine: "$title", Year: $year, Issue #: $issueNumber, Price: \$${price.toStringAsFixed(2)}',
    );
  }
}

// Reads user input asynchronously
Future<String> asyncInput(String prompt) async {
  stdout.write(prompt);
  return stdin.readLineSync() ?? '';
}

// Reads and parses integer input safely
Future<int> asyncIntInput(String prompt) async {
  while (true) {
    String input = await asyncInput(prompt);
    int? value = int.tryParse(input);
    if (value != null) return value;
    print('Invalid number, please try again.');
  }
}

// Reads and parses double input safely
Future<double> asyncDoubleInput(String prompt) async {
  while (true) {
    String input = await asyncInput(prompt);
    double? value = double.tryParse(input);
    if (value != null) return value;
    print('Invalid number, please enter a valid price.');
  }
}
