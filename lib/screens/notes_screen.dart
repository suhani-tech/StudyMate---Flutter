import 'package:flutter/material.dart';
import '../models/note_model.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../utils/app_data.dart';
import '../widgets/app_bottom_nav.dart';
import '../widgets/note_card.dart';
import 'note_editor_screen.dart';

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  String _activeFilter = 'All';
  final List<String> _filters = const ['All', 'Favorites', 'Pinned', 'Recent'];

  List<NoteModel> get _filteredNotes {
    if (_activeFilter == 'Favorites') {
      return AppData.notes.where((n) => n.isFavorite).toList();
    }
    return AppData.notes;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Saved Notes'),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.search_rounded)),
          IconButton(
              onPressed: () {}, icon: const Icon(Icons.filter_list_rounded)),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 4),
              SizedBox(
                height: 36,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _filters.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final filter = _filters[index];
                    final isActive = filter == _activeFilter;
                    return ChoiceChip(
                      label: Text(filter),
                      selected: isActive,
                      onSelected: (_) => setState(() => _activeFilter = filter),
                      selectedColor: AppColors.primary,
                      backgroundColor: AppColors.surface,
                      labelStyle: TextStyle(
                        fontSize: 12,
                        color:
                            isActive ? Colors.white : AppColors.textSecondary,
                        fontWeight: FontWeight.w600,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                        side: BorderSide(
                            color: isActive
                                ? AppColors.primary
                                : AppColors.border),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),
              const Text('Folders',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
              const SizedBox(height: 12),
              SizedBox(
                height: 90,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: AppData.folders.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (context, index) {
                    final folder = AppData.folders[index];
                    return Container(
                      width: 84,
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: folder.color,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(folder.icon,
                              color: AppColors.primaryDark, size: 22),
                          const SizedBox(height: 6),
                          Text(
                            folder.name,
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                fontSize: 10, fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),
              const Text('Saved Notes',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
              const SizedBox(height: 12),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _filteredNotes.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1.0,
                ),
                itemBuilder: (context, index) {
                  final note = _filteredNotes[index];
                  return NoteCard(
                    note: note,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                          builder: (_) => NoteEditorScreen(note: note)),
                    ),
                    onFavoriteToggle: () =>
                        setState(() => note.isFavorite = !note.isFavorite),
                  );
                },
              ),
              const SizedBox(height: 20),
              _buildStorageSummary(),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const NoteEditorScreen()),
        ),
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add_rounded, color: Colors.white),
      ),
      bottomNavigationBar: const AppBottomNav(currentIndex: 1),
    );
  }

  Widget _buildStorageSummary() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: AppShadows.soft,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _summaryStat('Total Notes', '${AppData.notes.length}',
              Icons.description_rounded),
          _summaryStat(
              'Favorites',
              '${AppData.notes.where((n) => n.isFavorite).length}',
              Icons.star_rounded),
          _summaryStat(
              'Folders', '${AppData.folders.length}', Icons.folder_rounded),
        ],
      ),
    );
  }

  Widget _summaryStat(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, size: 18, color: AppColors.primary),
        const SizedBox(height: 4),
        Text(value,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
        Text(label,
            style:
                const TextStyle(fontSize: 9, color: AppColors.textSecondary)),
      ],
    );
  }
}
