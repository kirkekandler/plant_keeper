import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:plant_keeper/state/auth/providers/user_id_provider.dart';
import '../../../state/plants/providers/plant_api_service_provider.dart';
import '../../components/search/search_empty_state_view.dart';
import '../../components/search/search_header_view.dart';
import '../../components/search/search_result_tile_view.dart';

class SearchView extends ConsumerStatefulWidget {
  const SearchView({super.key});

  @override
  ConsumerState<SearchView> createState() => _SearchPlantViewState();
}

class _SearchPlantViewState extends ConsumerState<SearchView> {
  final _searchController = TextEditingController();
  List<Map<String, dynamic>> _searchResults = [];
  bool _isLoading = false;
  bool _hasSearched = false;

  Future<void> _performSearch() async {
    final query = _searchController.text.trim();
    if (query.isEmpty) return;

    setState(() => _isLoading = true);

    final results = await ref.read(plantApiServiceProvider).searchPlants(query);

    setState(() {
      _searchResults = results;
      _isLoading = false;
      _hasSearched = true;
    });
  }

  Future<void> _onPlantSelected(Map<String, dynamic> apiPlant) async {
    final userId = ref.read(userIdProvider);
    if (userId == null) return;

    try {
      final plantId = apiPlant['id'];

      final preFilledPlant = await ref
          .read(plantApiServiceProvider)
          .getPlantDetailsForForm(plantId, userId);

      if (preFilledPlant != null && mounted) {
        context.push('/add-plant', extra: preFilledPlant);
      }
    } catch (e) {
      print("Error in request: $e");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Could not load details. Try again.")),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SearchHeaderView(
                controller: _searchController,
                onSearch: _performSearch,
              ),

              Expanded(
                child: _searchContent(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _searchContent() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator(color: Color(0xFF7CA982)));
    }

    if (_searchResults.isEmpty && _hasSearched) {
      return const SearchEmptyStateView();
    }

    return ListView.builder(
      itemCount: _searchResults.length,
      itemBuilder: (context, index) {
        return PlantSearchResultTileView(
          item: _searchResults[index],
          onTap: () => _onPlantSelected(_searchResults[index]),
        );
      },
    );
  }
}
