import 'package:flutter/material.dart';
import 'package:postkeeper/domain/models/location.dart';
import 'package:postkeeper/l10n/app_localizations.dart';
import 'package:postkeeper/ui/core/layout.dart';
import 'package:postkeeper/ui/core/location_card.dart';
import 'package:postkeeper/ui/style.dart';

class ContactAddresses extends StatelessWidget {
  const ContactAddresses({
    super.key,
    required this.locations,
    required this.saving,
    required this.onAdd,
    required this.onDelete,
  });

  final List<Location> locations;
  final bool saving;
  final VoidCallback onAdd;
  final ValueChanged<Location> onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return ListView(
      key: const ValueKey('contact-address-list'),
      children: [
        Row(
          children: [
            Expanded(
              child: Text(l10n.contactAddresses, style: sectionTextStyle),
            ),
            IconButton(
              key: const ValueKey('contact-add-address'),
              onPressed: saving ? null : onAdd,
              icon: const Icon(Icons.add),
            ),
          ],
        ),
        sectionVerticalSpace,
        if (locations.isEmpty) Text(l10n.contactNoAddresses),
        for (final location in locations)
          LocationCard(
            location: location,
            saving: saving,
            keyPrefix: 'contact',
            onDelete: () => onDelete(location),
          ),
      ],
    );
  }
}
