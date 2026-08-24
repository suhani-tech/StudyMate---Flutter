import 'package:flutter/material.dart';
import '../models/note_model.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

class NoteEditorScreen extends StatefulWidget {
  final NoteModel? note; // null when creating a brand new note

  const NoteEditorScreen({super.key, this.note});

  @override
  State<NoteEditorScreen> createState() => _NoteEditorScreenState();
}

class _NoteEditorScreenState extends State<NoteEditorScreen> {
  late final TextEditingController _titleController;
  late final TextEditingController _bodyController;
  Color _selectedColor = AppColors.primary;
  bool _isFavorite = false;

  late List<_StickyNote> _stickyNotes;

  final List<Color> _swatches = const [
    AppColors.primary,
    AppColors.ringBlue,
    AppColors.lowPriority,
    AppColors.mediumPriority,
    AppColors.highPriority,
    Colors.black87,
  ];

  static const List<String> _emojiSet = [
    '📚',
    '✏️',
    '✅',
    '⏰',
    '💡',
    '🔥',
    '🎯',
    '📌',
    '⭐',
    '🎉',
    '😀',
    '😴',
    '📅',
    '🧠',
    '☕',
    '📖',
  ];

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(
      text: widget.note?.title ?? 'This is a new note title',
    );
    _bodyController = TextEditingController(
      text: '- Headings\n'
          '• Revise chapter 5 annotations\n'
          '• Light showers\n'
          '• Highlight annotations\n'
          '• Multi to sync new assignments\n',
    );
    _isFavorite = widget.note?.isFavorite ?? false;
    _stickyNotes = [
      _StickyNote('Revise\nChapter 5', AppColors.pastelPink),
      _StickyNote('Exam on\nFriday', AppColors.pastelBlue),
      _StickyNote('Complete\nAssignment', AppColors.pastelMint),
    ];
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  void _showSnack(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 2)),
    );
  }

  /// Inserts text at the current cursor position in the body field
  /// (or at the end, if nothing is focused yet).
  void _insertIntoBody(String text) {
    final currentText = _bodyController.text;
    final selection = _bodyController.selection;
    final cursorIndex =
        selection.start >= 0 ? selection.start : currentText.length;

    final newText = currentText.replaceRange(
      cursorIndex.clamp(0, currentText.length),
      cursorIndex.clamp(0, currentText.length),
      text,
    );

    setState(() {
      _bodyController.text = newText;
      _bodyController.selection = TextSelection.collapsed(
        offset: cursorIndex + text.length,
      );
    });
  }

  void _openEmojiPicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Insert Emoji',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
            const SizedBox(height: 14),
            Wrap(
              spacing: 14,
              runSpacing: 14,
              children: _emojiSet
                  .map(
                    (emoji) => GestureDetector(
                      onTap: () {
                        _insertIntoBody(emoji);
                        Navigator.of(context).pop();
                      },
                      child: Text(emoji, style: const TextStyle(fontSize: 26)),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  void _addStickyNote() {
    final colors = [
      AppColors.pastelPink,
      AppColors.pastelBlue,
      AppColors.pastelMint,
      AppColors.pastelCream,
      AppColors.pastelPeach
    ];
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: const Text('New Sticky Note', style: TextStyle(fontSize: 15)),
        content: TextField(
          controller: controller,
          autofocus: true,
          maxLines: 2,
          decoration: const InputDecoration(hintText: 'e.g. Submit report'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              if (controller.text.trim().isNotEmpty) {
                setState(() {
                  _stickyNotes.add(
                    _StickyNote(controller.text.trim(),
                        colors[_stickyNotes.length % colors.length]),
                  );
                });
              }
              Navigator.of(dialogContext).pop();
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  void _pickFromGalleryOrCamera(String source) {
    _showSnack('$source attachment is a UI placeholder in this prototype.');
  }

  void _handleSave() {
    _showSnack('Note saved locally ✓');
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('My Notes'),
        actions: [
          IconButton(
            onPressed: () => _showSnack(
                'Search inside this note is not enabled in this prototype.'),
            icon: const Icon(Icons.search_rounded),
          ),
          IconButton(
            onPressed: () =>
                _showSnack('Share is a UI placeholder in this prototype.'),
            icon: const Icon(Icons.ios_share_rounded),
          ),
          IconButton(
              onPressed: _handleSave, icon: const Icon(Icons.save_outlined)),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: _titleController,
                style:
                    const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  hintText: 'Title is a user note title',
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: AppShadows.soft,
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Sample notebook',
                                style: TextStyle(
                                    fontSize: 15, fontWeight: FontWeight.w700)),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: AppColors.lowPriority.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Text('Auto Saved ✓',
                                  style: TextStyle(
                                      fontSize: 9,
                                      color: AppColors.lowPriority)),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        TextField(
                          controller: _bodyController,
                          maxLines: null,
                          minLines: 6,
                          style: TextStyle(
                              fontSize: 12, color: _selectedColor, height: 1.6),
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            isDense: true,
                            hintText: 'Start typing your notes here...',
                          ),
                        ),
                        const SizedBox(height: 16),
                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: _stickyNotes
                              .map(
                                (sticky) => GestureDetector(
                                  onTap: () => setState(
                                      () => _stickyNotes.remove(sticky)),
                                  child: Container(
                                    width: 96,
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: sticky.color,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(sticky.text,
                                            style: const TextStyle(
                                                fontSize: 10,
                                                fontWeight: FontWeight.w600)),
                                        const SizedBox(height: 4),
                                        const Text('tap to remove',
                                            style: TextStyle(
                                                fontSize: 7,
                                                color:
                                                    AppColors.textSecondary)),
                                      ],
                                    ),
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                        const SizedBox(height: 20),
                        const Text('Annotation color',
                            style: TextStyle(
                                fontSize: 11, color: AppColors.textSecondary)),
                        const SizedBox(height: 8),
                        Row(
                          children: _swatches
                              .map(
                                (c) => GestureDetector(
                                  onTap: () =>
                                      setState(() => _selectedColor = c),
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 10),
                                    width: 26,
                                    height: 26,
                                    decoration: BoxDecoration(
                                      color: c,
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: _selectedColor == c
                                            ? AppColors.textPrimary
                                            : Colors.transparent,
                                        width: 2,
                                      ),
                                    ),
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              // Bottom formatting toolbar — every icon now has a real
              // onTap handler instead of being purely decorative.
              Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: AppShadows.soft,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _ToolbarButton(
                        icon: Icons.emoji_emotions_outlined,
                        label: 'Emoji',
                        onTap: _openEmojiPicker),
                    _ToolbarButton(
                        icon: Icons.style_outlined,
                        label: 'Stickers',
                        onTap: _addStickyNote),
                    _ToolbarButton(
                        icon: Icons.image_outlined,
                        label: 'Gallery',
                        onTap: () => _pickFromGalleryOrCamera('Gallery')),
                    _ToolbarButton(
                        icon: Icons.camera_alt_outlined,
                        label: 'Camera',
                        onTap: () => _pickFromGalleryOrCamera('Camera')),
                    _ToolbarButton(
                        icon: Icons.sticky_note_2_outlined,
                        label: 'Sticky Note',
                        onTap: _addStickyNote),
                    _ToolbarButton(
                      icon: _isFavorite
                          ? Icons.favorite_rounded
                          : Icons.favorite_border_rounded,
                      label: 'Favorite',
                      iconColor: _isFavorite
                          ? AppColors.highPriority
                          : AppColors.primary,
                      onTap: () => setState(() => _isFavorite = !_isFavorite),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


class _StickyNote {
  final String text;
  final Color color;
  _StickyNote(this.text, this.color);
}

class _ToolbarButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color? iconColor;

  const _ToolbarButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 20, color: iconColor ?? AppColors.primary),
            const SizedBox(height: 2),
            Text(label,
                style: const TextStyle(
                    fontSize: 8, color: AppColors.textSecondary)),
          ],
        ),
      ),
    );
  }
}
