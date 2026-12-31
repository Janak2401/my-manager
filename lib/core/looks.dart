import 'package:flutter/material.dart';

/// Colours people can pick, each in a dark and a light shade.
const pickableColors = <({String name, int dark, int light})>[
  (name: 'red', dark: 0xFFB3261E, light: 0xFFFF9C94),
  (name: 'rust', dark: 0xFFB4481E, light: 0xFFF5AE8E),
  (name: 'orange', dark: 0xFFBF5000, light: 0xFFFFBE73),
  (name: 'brown', dark: 0xFF6D4534, light: 0xFFD3B4A3),
  (name: 'mustard', dark: 0xFF8A6100, light: 0xFFF5D365),
  (name: 'olive', dark: 0xFF5C5B1C, light: 0xFFD0CD86),
  (name: 'lime', dark: 0xFF5A7A00, light: 0xFFCBE65C),
  (name: 'green', dark: 0xFF3B7A2A, light: 0xFF9BD98A),
  (name: 'mint', dark: 0xFF137A50, light: 0xFF96EBC4),
  (name: 'teal', dark: 0xFF0B7A75, light: 0xFF74D3CD),
  (name: 'cyan', dark: 0xFF00708F, light: 0xFF8CE0FA),
  (name: 'blue', dark: 0xFF2F5BD0, light: 0xFF9DBDFF),
  (name: 'indigo', dark: 0xFF2C3A94, light: 0xFFB0B8F0),
  (name: 'violet', dark: 0xFF5B4BB5, light: 0xFFCFBEFF),
  (name: 'plum', dark: 0xFF8A3A8F, light: 0xFFDFA8E6),
  (name: 'magenta', dark: 0xFFB01A8E, light: 0xFFFF9BE4),
  (name: 'pink', dark: 0xFFB0306A, light: 0xFFFFB3CF),
  (name: 'slate', dark: 0xFF55627A, light: 0xFFBAC4D6),
];

/// What a new category or flair starts with.
const defaultColor = 0xFF2F5BD0;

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

/// Black or white, whichever is easier to see on [background].
Color markOn(Color background) =>
    ThemeData.estimateBrightnessForColor(background) == Brightness.dark
    ? Colors.white
    : Colors.black;
