import 'package:flutter/material.dart';
import 'package:postkeeper/domain/models/location.dart';
import 'package:postkeeper/l10n/app_localizations.dart';
import 'package:postkeeper/ui/core/geography_names.dart';
import 'package:postkeeper/ui/style.dart';

class LocationCard extends StatelessWidget {
  const LocationCard({
    super.key,
    required this.location,
    required this.saving,
    required this.onDelete,
    required this.keyPrefix,
  });
  final Location location;
  final bool saving;
  final VoidCallback onDelete;
  final String keyPrefix;
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Card(
      color: surfaceMutedColor,
      child: ListTile(
        key: ValueKey('$keyPrefix-location-${location.id}'),
        trailing: IconButton(
          key: ValueKey('$keyPrefix-delete-address-${location.id}'),
          onPressed: saving ? null : onDelete,
          icon: const Icon(Icons.delete_outline),
        ),
        leading: const Icon(Icons.location_on_outlined),
        title: Text(location.name),
        subtitle: Text(
          [
            getCountryName(location.countryCode, l10n),
            if (location.address?.trim().isNotEmpty ?? false) location.address!,
          ].join('\n'),
        ),
      ),
    );
  }
}
