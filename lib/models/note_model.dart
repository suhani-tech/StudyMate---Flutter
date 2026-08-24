import 'package:flutter/material.dart';

/// Simple in-memory Note model used on the Notes screen (folders +
/// saved note cards, as seen in the wireframes).
class NoteModel {
  final String id;
  final String title;
  final String subject;
  final String lastEdited;
  final Color color; // pastel card color, matches folder color
  bool isFavorite;

  NoteModel({
    required this.id,
    required this.title,
    required this.subject,
    required this.lastEdited,
    required this.color,
    this.isFavorite = false,
  });
}

/// A folder used to group notes on the Notes screen.
class NoteFolder {
  final String name;
  final Color color;
  final IconData icon;

  const NoteFolder({
    required this.name,
    required this.color,
    required this.icon,
  });
}
