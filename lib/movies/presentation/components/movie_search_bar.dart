import 'package:flutter/material.dart';

class MovieSearchBar extends StatefulWidget {
  final VoidCallback? onBack;
  final ValueChanged<String> onSubmitted;
  final VoidCallback onClear;
  const MovieSearchBar({
    super.key,
    this.onBack,
    required this.onSubmitted,
    required this.onClear,
  });

  @override
  State<MovieSearchBar> createState() => _MovieSearchBarState();
}

class _MovieSearchBarState extends State<MovieSearchBar> {
  late final TextEditingController _searchController;
  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 8, 16, 8),
      child: Row(
        children: [
          if (widget.onBack != null)
            IconButton(
              onPressed: widget.onBack,
              tooltip: 'Back',
              icon: const Icon(Icons.arrow_back_ios_new, size: 20),
            ),
          Expanded(
            child: TextField(
              onSubmitted: widget.onSubmitted,
              controller: _searchController,
              onChanged: (value) {
                if (value.isEmpty) {
                  widget.onClear();
                }
              },
              autofocus: true,
              textInputAction: TextInputAction.search,
              style: const TextStyle(fontSize: 16),
              decoration: InputDecoration(
                hintText: 'Search for a movie',
                hintStyle: TextStyle(color: Colors.grey[500]),
                filled: true,
                fillColor: const Color(0xFF1C1C1E),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                suffixIcon: ValueListenableBuilder<TextEditingValue>(
                  valueListenable: _searchController,
                  builder: (context, value, child) {
                    if (value.text.isEmpty) {
                      return const SizedBox.shrink();
                    }
                    return IconButton(
                      onPressed: () {
                        _searchController.clear();
                        widget.onClear();
                      },
                      tooltip: 'Clear search',
                      icon: const Icon(Icons.close, size: 20),
                    );
                  },
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          IconButton.filled(
            onPressed: () {
              widget.onSubmitted(_searchController.text);
            },
            tooltip: 'Search',
            icon: const Icon(Icons.search),
          ),
        ],
      ),
    );
  }
}
