# Library Manager - AZ793

This is a simple console-based Dart application that allows users to manage a small personal library containing books and magazines.

## Project Description

The user is prompted to enter a number of items (books or magazines), and then asked to input the details for each item, including:
- Title
- Year
- Price
- Author (for books)
- Issue number (for magazines)

The application uses object-oriented programming with class inheritance and handles user input using asynchronous programming (`async`/`await`, `Future`).

## Features

- Dynamic user input handling
- Abstract base class for shared properties
- Inheritance for specific item types (books and magazines)
- Async input processing
- Organized data into separate lists for books and magazines
- Clear result display with all item details including price

## Class Structure

- `LibraryItem`: Abstract base class containing `title`, `year`, and `price`
- `Book`: Inherits from `LibraryItem` and adds `author`
- `Magazine`: Inherits from `LibraryItem` and adds `issueNumber`

## How to Run

1. Make sure Dart SDK is installed on your machine.
2. Open a terminal and navigate to the project folder.
3. Run the application using:

```bash
dart run main.dart
