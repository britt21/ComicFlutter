import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../../../core/util/adaptive_layout.dart';
import '../bloc/locations_bloc.dart';
import '../bloc/locations_event.dart';
import '../bloc/locations_state.dart';
import '../widgets/error_dialog.dart';
import 'location_detail_page.dart';
import '../../domain/entities/location.dart';

class LocationListPage extends StatefulWidget {
  const LocationListPage({super.key});

  @override
  State<LocationListPage> createState() => _LocationListPageState();
}

class _LocationListPageState extends State<LocationListPage> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  String? _selectedType;
  Location? _selectedLocation;

  final List<String> _locationTypes = [
    'Planet', 'Cluster', 'Space station', 'Microverse', 'TV', 'Resort',
    'Fantasy town', 'Dream', 'Dimension', 'unknown'
  ];

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent * 0.9) {
      context.read<LocationsBloc>().add(LoadMoreLocationsEvent());
    }
  }

  void _onSearch() {
    context.read<LocationsBloc>().add(GetLocationsEvent(
      name: _searchController.text.isEmpty ? null : _searchController.text,
      type: _selectedType,
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rick and Morty Locations'),
      ),
      body: AdaptiveLayout(
        mobile: _buildList(context),
        desktop: Row(
          children: [
            SizedBox(width: 400, child: _buildList(context)),
            const VerticalDivider(width: 1),
            Expanded(
              child: _selectedLocation == null
                  ? const Center(child: Text('Select a location to see details'))
                  : LocationDetailPage(
                      key: ValueKey(_selectedLocation!.id),
                      location: _selectedLocation!,
                      isSecondary: true,
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildList(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Search by name...',
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.search),
                      onPressed: _onSearch,
                    ),
                    border: const OutlineInputBorder(),
                  ),
                  onSubmitted: (_) => _onSearch(),
                ),
              ),
              const SizedBox(width: 8),
              DropdownButton<String>(
                hint: const Text('Type'),
                value: _selectedType,
                items: [
                  const DropdownMenuItem(value: null, child: Text('All')),
                  ..._locationTypes.map((type) => DropdownMenuItem(
                        value: type,
                        child: Text(type),
                      )),
                ],
                onChanged: (value) {
                  setState(() {
                    _selectedType = value;
                  });
                  _onSearch();
                },
              ),
            ],
          ),
        ),
        Expanded(
          child: BlocConsumer<LocationsBloc, LocationsState>(
            listener: (context, state) {
              if (state is LocationsError) {
                ErrorDialog.show(context, state.message, onRetry: state.retry as VoidCallback?);
              }
            },
            builder: (context, state) {
              if (state is LocationsLoading) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is LocationsLoaded) {
                return RefreshIndicator(
                  onRefresh: () async {
                    context.read<LocationsBloc>().add(GetLocationsEvent(
                      name: _searchController.text.isEmpty ? null : _searchController.text,
                      type: _selectedType,
                      isRefresh: true,
                    ));
                  },
                  child: Column(
                    children: [
                      if (state.lastUpdated != null)
                        Padding(
                          padding: const EdgeInsets.all(4.0),
                          child: Text(
                            'Last updated: ${DateFormat.yMd().add_jm().format(state.lastUpdated!)}',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ),
                      Expanded(
                        child: ListView.builder(
                          controller: _scrollController,
                          itemCount: state.hasReachedMax
                              ? state.locations.length
                              : state.locations.length + 1,
                          itemBuilder: (context, index) {
                            if (index >= state.locations.length) {
                              return const Center(
                                child: Padding(
                                  padding: EdgeInsets.all(8.0),
                                  child: CircularProgressIndicator(),
                                ),
                              );
                            }
                            final location = state.locations[index];
                            final isSelected = _selectedLocation?.id == location.id;
                            
                            return ListTile(
                              selected: isSelected,
                              title: Text(location.name),
                              subtitle: Text('${location.type} • ${location.dimension}'),
                              trailing: const Icon(Icons.chevron_right),
                              onTap: () {
                                if (AdaptiveLayout.isDesktop(context)) {
                                  setState(() {
                                    _selectedLocation = location;
                                  });
                                } else {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => LocationDetailPage(location: location),
                                    ),
                                  );
                                }
                              },
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                );
              } else if (state is LocationsInitial) {
                return const Center(child: Text('Start exploring!'));
              }
              return const Center(child: Text('No locations found.'));
            },
          ),
        ),
      ],
    );
  }
}
