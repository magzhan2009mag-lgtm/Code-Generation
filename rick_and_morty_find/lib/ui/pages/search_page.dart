import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../bloc/character_bloc.dart';
import '../widgets/custom_list_tile.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final _searchController = TextEditingController();
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    final state = context.read<CharacterBloc>().state;
    // Если HydratedBloc восстановил прошлый поиск — показываем его без запроса.
    if (state case CharacterLoaded(:final query)) {
      _searchController.text = query;
    } else {
      _fetch(page: 1);
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _fetch({required int page}) {
    context
        .read<CharacterBloc>()
        .add(CharacterEvent.fetch(name: _searchController.text, page: page));
  }

  /// Запрос уходит через 500 мс после того, как пользователь перестал печатать.
  void _onSearchChanged(String _) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () => _fetch(page: 1));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: TextField(
            controller: _searchController,
            onChanged: _onSearchChanged,
            decoration: InputDecoration(
              hintText: 'Имя персонажа',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
        ),
        Expanded(
          child: BlocBuilder<CharacterBloc, CharacterState>(
            builder: (context, state) => switch (state) {
              CharacterLoading() =>
                const Center(child: CircularProgressIndicator()),
              CharacterError(:final page) => Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text('Ошибка загрузки'),
                      TextButton(
                        onPressed: () => _fetch(page: page),
                        child: const Text('Повторить'),
                      ),
                    ],
                  ),
                ),
              CharacterLoaded(:final characterPage) when characterPage.results.isEmpty =>
                const Center(child: Text('Ничего не найдено')),
              CharacterLoaded(:final characterPage, :final page) => Column(
                  children: [
                    Expanded(
                      child: RefreshIndicator(
                        onRefresh: () async => _fetch(page: page),
                        child: ListView.builder(
                          itemCount: characterPage.results.length,
                          itemBuilder: (context, index) => CustomListTile(
                            character: characterPage.results[index],
                          ),
                        ),
                      ),
                    ),
                    _Pagination(
                      page: page,
                      pages: characterPage.info.pages,
                      total: characterPage.info.count,
                      onPage: (p) => _fetch(page: p),
                    ),
                  ],
                ),
            },
          ),
        ),
      ],
    );
  }
}

class _Pagination extends StatelessWidget {
  const _Pagination({
    required this.page,
    required this.pages,
    required this.total,
    required this.onPage,
  });

  final int page;
  final int pages;
  final int total;
  final ValueChanged<int> onPage;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Row(
        children: [
          IconButton(
            onPressed: page > 1 ? () => onPage(page - 1) : null,
            icon: const Icon(Icons.chevron_left),
          ),
          Expanded(
            child: Text(
              'Страница $page из $pages · найдено: $total',
              textAlign: TextAlign.center,
            ),
          ),
          IconButton(
            onPressed: page < pages ? () => onPage(page + 1) : null,
            icon: const Icon(Icons.chevron_right),
          ),
        ],
      ),
    );
  }
}
