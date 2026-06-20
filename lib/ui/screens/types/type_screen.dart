import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:pokedex/data/models/models.dart';
import 'package:pokedex/providers.dart';
import 'package:pokedex/ui/theme/theme.dart';
import 'package:pokedex/ui/widgets/pokemon_card.dart';
import 'package:pokedex/ui/widgets/type_chip.dart';
import 'package:pokedex/utils/utils.dart';

class TypeScreen extends ConsumerStatefulWidget {
  const TypeScreen({super.key});

  @override
  ConsumerState<TypeScreen> createState() => _TypeScreenState();
}

class _TypeScreenState extends ConsumerState<TypeScreen> {
  final _searchController = TextEditingController();

  List<NamedResource> _allTypes = [];
  String? _selectedType;
  String _searchQuery = '';
  bool _vmReady = false;

  List<PokemonEntry> _currentList = [];
  List<PokemonEntry> _displayList = [];
  bool _loadingList = false;

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);
    _init();
  }

  Future<void> _init() async {
    final vm = await ref.read(pokeViewModelProvider.future);
    final prefs = await ref.read(appPreferencesProvider.future);
    final lastType = prefs.lastSelectedType;

    if (!mounted) return;
    setState(() {
      _allTypes = vm.allTypes;
      _vmReady = true;
    });

    if (lastType != null && _allTypes.any((t) => t.name == lastType)) {
      await _selectType(lastType);
    } else {
      await _loadDefaultList();
    }
  }

  Future<void> _loadDefaultList() async {
    if (!mounted) return;
    setState(() => _loadingList = true);

    final vm = await ref.read(pokeViewModelProvider.future);
    final result = await vm.getPopularPokemon(1);

    if (!mounted) return;
    setState(() {
      _currentList = result?.results ?? [];
      _displayList = _currentList;
      _loadingList = false;
    });
  }

  void _onSearchChanged() {
    final q = _searchController.text.trim().toLowerCase();
    if (q == _searchQuery) return;
    setState(() {
      _searchQuery = q;
      if (q.isNotEmpty) {
        _selectedType = null;
      }
    });
    _applySearch(q);
  }

  void _applySearch(String q) {
    if (q.isEmpty) {
      setState(() => _displayList = List.from(_currentList));
      return;
    }
    setState(() {
      _displayList = _currentList
          .where((e) => e.name.toLowerCase().contains(q))
          .toList();
    });
  }

  Future<void> _selectType(String typeName) async {
    final next = _selectedType == typeName ? null : typeName;
    
    setState(() {
      _selectedType = next;
      _loadingList = true;
    });

    if (_searchController.text.isNotEmpty) {
      _searchQuery = '';
      _searchController.clear();
    }

    ref.read(appPreferencesProvider.future)
        .then((prefs) => prefs.setLastSelectedType(next));

    final vm = await ref.read(pokeViewModelProvider.future);

    List<PokemonEntry> list;
    try {
      if (next == null) {
        final result = await vm.getPopularPokemon(1);
        list = result?.results ?? [];
      } else {
        list = await vm.getPokemonByType(next);
      }
    } catch (e) {
      list = [];
    }

    if (!mounted) return;
    setState(() {
      _currentList = list;
      _displayList = list;
      _loadingList = false;
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: screenBackground,
      appBar: AppBar(
        title: Text('Explorar por Tipo', style: heading1),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(52),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
            child: TextField(
              controller: _searchController,
              style: body1.copyWith(color: textPrimary),
              decoration: InputDecoration(
                hintText: 'Buscar Pokémon…',
                hintStyle: body1.copyWith(color: textSecondary),
                prefixIcon: const Icon(Icons.search, color: textSecondary),
                filled: true,
                fillColor: searchBarBg,
                contentPadding: EdgeInsets.zero,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear, color: textSecondary),
                        onPressed: () => _searchController.clear(),
                      )
                    : null,
              ),
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          if (_vmReady && _allTypes.isNotEmpty)
            SizedBox(
              height: 46,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _allTypes.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (_, i) {
                  final t = _allTypes[i];
                  return TypeChip(
                    typeName: t.name,
                    isSelected: _selectedType == t.name,
                    onTap: () => _selectType(t.name),
                  );
                },
              ),
            ),

          const SizedBox(height: 8),

          Expanded(
            child: _loadingList
                ? const Center(
                    child: CircularProgressIndicator(color: accentRed))
                : _displayList.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.search_off,
                                color: textSecondary, size: 64),
                            const SizedBox(height: 12),
                            Text('Nenhum Pokémon encontrado', style: body1),
                          ],
                        ),
                      )
                    : GridView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                          childAspectRatio: 0.65,
                        ),
                        itemCount: _displayList.length,
                        itemBuilder: (context, index) {
                          final entry = _displayList[index];
                          final id = idFromUrl(entry.url);
                          return PokemonCard(
                            pokemon: entry,
                            onTap: () => context.push('/detail/$id'),
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }
}
