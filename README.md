# university_app

# Level 1: Theory Questions

# no.1 
# Navigator.push() adds a new screen on top of the navigation stack, while Navigator.pop() removes the current screen and returns to the previous one.

# Real-world analogy: Thinking of a stack of books. Navigator.push() is like placing a new book on top of the stack. Navigator.pop() is like removing the top book from the stack, revealing the book underneath.

# no.2
# MaterialPageRoute builds a screen with a platform-specific transition animation (slide from right on Android, slide from bottom on iOS). We need it to define how the screen appears and to provide the builder function that creates the actual screen widget.


# no.3
# A navigation stack is a LIFO (Last-In-First-Out) data structure that keeps track of all the screens in your app. The most recent screen is on top, and when you press back, you remove the top screen to reveal the one beneath it.

# no.4 
# Named routes use string identifiers defined in the MaterialApp routes table, making navigation cleaner as your app grows. Direct Navigator.push() creates the route instance directly in the navigation call. Named routes are better for organization and maintenance because you only change route definitions in one place.

# no.5
# Use BottomNavigationBar for main sections of your app that users switch between frequently. It doesn't push onto the stack—it just switches between views. Example: A shopping app with Home, Search, and Profile tabs that users access constantly without wanting to navigate back and forth.


























A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
