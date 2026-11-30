import 'package:flutter/material.dart';
import 'package:postkeeper/data/repositories/location_repository.dart';
import 'package:postkeeper/domain/models/location.dart';
import 'package:postkeeper/l10n/app_localizations.dart';
import 'package:postkeeper/ui/core/location_card.dart';
import 'package:postkeeper/ui/core/secondary_view_layout.dart';

class LocationListViewModel extends ChangeNotifier {
  LocationListViewModel({required this.repository})
    : locations = repository.getAllLocations();
  final LocationRepository repository;
  Future<List<Location>> locations;
  bool busy = false;
  bool _disposed = false;

  Future<LocationDeletionResult> delete(String id) async {
    busy = true;
    notifyListeners();
    try {
      final result = await repository.deleteLocation(id);
      if (result.deleted && !_disposed) {
        locations = repository.getAllLocations();
      }
      return result;
    } finally {
      busy = false;
      if (!_disposed) notifyListeners();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}

class LocationListView extends StatelessWidget {
  const LocationListView({super.key, required this.viewModel});
  final LocationListViewModel viewModel;

  Future<void> _delete(BuildContext context, Location location) async {
    final l10n = AppLocalizations.of(context);
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.locationListDelete),
        content: Text(l10n.locationListConfirm(location.name)),
        actions: [
          TextButton(
            key: const ValueKey('location-delete-cancel'),
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.contactCancel),
          ),
          TextButton(
            key: const ValueKey('location-delete-confirm'),
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.locationListDelete),
          ),
        ],
      ),
    );
    if (confirm != true || !context.mounted) return;
    try {
      final result = await viewModel.delete(location.id);
      if (!context.mounted) return;
      final messages = [
        if (result.postcard) l10n.locationListUsedPostcard,
        if (result.contact) l10n.locationListUsedContact,
        if (result.notFound) l10n.locationListDeleteError,
      ];
      if (messages.isNotEmpty) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(messages.join('\n'))));
      }
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.locationListDeleteError)));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SecondaryViewLayout(
      title: l10n.locationListTitle,
      child: ListenableBuilder(
        listenable: viewModel,
        builder: (context, _) => FutureBuilder<List<Location>>(
          future: viewModel.locations,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Center(child: Text(l10n.locationListLoadError));
            }
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }
            final locations = snapshot.data!;
            if (locations.isEmpty) {
              return Center(child: Text(l10n.locationListEmpty));
            }
            return ListView.builder(
              key: const ValueKey('locations-list'),
              itemCount: locations.length,
              itemBuilder: (context, index) {
                final location = locations[index];
                return LocationCard(
                  location: location,
                  keyPrefix: 'location',
                  saving: viewModel.busy,
                  onDelete: () => _delete(context, location),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
