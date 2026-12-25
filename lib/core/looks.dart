import 'package:flutter/material.dart';

/// Colours people can pick, with names for screen readers.
const pickableColors = {
  0xFF2F5BD0: 'Blue',
  0xFF0B7A75: 'Teal',
  0xFF3B7A2A: 'Green',
  0xFF8A6100: 'Mustard',
  0xFFB4481E: 'Rust',
  0xFFB3261E: 'Red',
  0xFFB0306A: 'Pink',
  0xFF8A3A8F: 'Plum',
  0xFF5B4BB5: 'Violet',
  0xFF55627A: 'Slate',
};

/// Icons people can pick. The keys are saved in the database, so never rename
/// or remove one.
const pickableIcons = <String, (IconData, String)>{
  'play': (Icons.play_arrow_outlined, 'Play'),
  'spark': (Icons.auto_awesome_outlined, 'Sparkle'),
  'heart': (Icons.favorite_border, 'Heart'),
  'home': (Icons.home_outlined, 'Home'),
  'cart': (Icons.shopping_cart_outlined, 'Shopping cart'),
  'food': (Icons.restaurant_outlined, 'Food'),
  'music': (Icons.music_note_outlined, 'Music'),
  'game': (Icons.sports_esports_outlined, 'Game controller'),
  'book': (Icons.menu_book_outlined, 'Book'),
  'school': (Icons.school_outlined, 'Education'),
  'work': (Icons.work_outline, 'Work bag'),
  'cloud': (Icons.cloud_outlined, 'Cloud'),
  'phone': (Icons.smartphone_outlined, 'Phone'),
  'wifi': (Icons.wifi, 'Wi-Fi'),
  'bolt': (Icons.bolt_outlined, 'Electricity'),
  'car': (Icons.directions_car_outlined, 'Car'),
  'flight': (Icons.flight_outlined, 'Flight'),
  'fitness': (Icons.fitness_center_outlined, 'Fitness'),
  'shield': (Icons.shield_outlined, 'Shield'),
  'tag': (Icons.sell_outlined, 'Tag'),
};

IconData iconFor(String? key) =>
    (pickableIcons[key] ?? pickableIcons['tag']!).$1;

/// The picked colour, lightened in the dark theme so it stays readable.
Color displayColor(BuildContext context, int color) =>
    Theme.of(context).brightness == Brightness.dark
    ? Color.lerp(Color(color), Colors.white, 0.45)!
    : Color(color);
