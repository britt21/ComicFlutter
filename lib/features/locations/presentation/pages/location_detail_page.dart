import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../injection_container.dart';
import '../../domain/entities/location.dart';
import '../bloc/residents_bloc.dart';
import '../bloc/residents_event.dart';
import '../bloc/residents_state.dart';

class LocationDetailPage extends StatelessWidget {
  final Location location;
  final bool isSecondary;

  const LocationDetailPage({
    super.key,
    required this.location,
    this.isSecondary = false,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ResidentsBloc(getResidents: sl())
        ..add(GetResidentsEvent(location.residents)),
      child: Scaffold(
        appBar: isSecondary ? null : AppBar(
          title: Text(location.name),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                location.name,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 8),
              _buildInfoRow(context, 'Type', location.type),
              _buildInfoRow(context, 'Dimension', location.dimension),
              const SizedBox(height: 24),
              Text(
                'Residents (First 6)',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              BlocBuilder<ResidentsBloc, ResidentsState>(
                builder: (context, state) {
                  if (state is ResidentsLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is ResidentsLoaded) {
                    if (state.residents.isEmpty) {
                      return const Text('No residents found.');
                    }
                    return GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                        maxCrossAxisExtent: 200,
                        childAspectRatio: 0.8,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                      ),
                      itemCount: state.residents.length,
                      itemBuilder: (context, index) {
                        final resident = state.residents[index];
                        return Card(
                          clipBehavior: Clip.antiAlias,
                          child: Column(
                            children: [
                              Expanded(
                                child: CachedNetworkImage(
                                  imageUrl: resident.image,
                                  placeholder: (context, url) => const Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                  errorWidget: (context, url, error) =>
                                      const Icon(Icons.error),
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  children: [
                                    Text(
                                      resident.name,
                                      style: const TextStyle(fontWeight: FontWeight.bold),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    Text(resident.status),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  } else if (state is ResidentsError) {
                    return Text('Error: ${state.message}');
                  }
                  return Container();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(BuildContext context, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Text('$label: ', style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(value),
        ],
      ),
    );
  }
}
