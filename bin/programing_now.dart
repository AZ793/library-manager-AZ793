import 'class_page.dart';

Future<void> main() async {
  List<Book> books = [];
  List<Magazine> magazines = [];

  int itemCount = await asyncIntInput('How many items do you want to enter? ');

  for (int i = 0; i < itemCount; i++) {
    print('\nItem ${i + 1}');
    String type = await asyncInput(
      'Enter type (book/magazine): ',
    ).then((t) => t.toLowerCase());

    String title = await asyncInput('Enter title: ');
    int year = await asyncIntInput('Enter year: ');
    double price = await asyncDoubleInput('Enter price: ');

    if (type == 'book') {
      String author = await asyncInput('Enter author: ');
      books.add(Book(title, year, price, author));
    } else if (type == 'magazine') {
      int issueNumber = await asyncIntInput('Enter issue number: ');
      magazines.add(Magazine(title, year, price, issueNumber));
    } else {
      print('Invalid type. Skipping this item.');
    }
  }

  // Display results
  print('\n--- Library Summary ---');

  if (books.isNotEmpty) {
    print('\nBooks:');
    for (var book in books) {
      book.display();
    }
  }

  if (magazines.isNotEmpty) {
    print('\nMagazines:');
    for (var magazine in magazines) {
      magazine.display();
    }
  }

  if (books.isEmpty && magazines.isEmpty) {
    print('No valid items were added.');
  }
}
