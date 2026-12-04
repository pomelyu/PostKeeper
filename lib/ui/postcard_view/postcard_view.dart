import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:postkeeper/data/models/postcard.dart';
import 'package:postkeeper/data/repositories/postcard_repository.dart';
import 'package:postkeeper/l10n/app_localizations.dart';
import 'package:postkeeper/router.dart';
import 'package:postkeeper/ui/core/layout.dart';
import 'package:postkeeper/ui/core/secondary_view_layout.dart';

import 'postcard_actions.dart';
import 'postcard_image.dart';
import 'postcard_info.dart';

class PostcardViewModel extends ChangeNotifier {
  PostcardViewModel(
    this._postcard, {
    required this.repository,
    required this.onChanged,
  });
  Postcard _postcard;
  final PostcardRepository repository;
  final VoidCallback onChanged;
  bool saving = false;
  bool _disposed = false;

  Future<void> initialize() async {
    final current = await repository.getPostcardById(_postcard.id);
    if (_disposed ||
        current == null ||
        saving ||
        current.isFavorite == _postcard.isFavorite) {
      return;
    }
    _postcard = current;
    notifyListeners();
  }

  Future<void> toggleFavorite() async {
    if (saving) return;
    saving = true;
    notifyListeners();
    try {
      await repository.setFavorite(_postcard.id, !_postcard.isFavorite);
      final current = await repository.getPostcardById(_postcard.id);
      onChanged();
      if (!_disposed && current != null) _postcard = current;
    } finally {
      if (!_disposed) {
        saving = false;
        notifyListeners();
      }
    }
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }

  Postcard get postcard => _postcard;
  bool _showBack = false;
  bool get showBack => _showBack;
  void selectSide(bool back) {
    if (_showBack == back) return;
    _showBack = back;
    notifyListeners();
  }
}

class PostcardView extends StatelessWidget {
  const PostcardView({super.key, required this.viewModel});
  final PostcardViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, _) {
        final postcard = viewModel.postcard;
        return SecondaryViewLayout(
          title: postcard.title?.trim().isNotEmpty == true
              ? postcard.title!
              : l10n.postcardTitle,
          child: Column(
            children: [
              PostcardActions(
                postcard: postcard,
                onEdit: () =>
                    context.push(postcardEditViewURI, extra: postcard),
                onFavorite: viewModel.saving
                    ? null
                    : () async {
                        try {
                          await viewModel.toggleFavorite();
                        } catch (_) {
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(l10n.favoriteSaveError)),
                            );
                          }
                        }
                      },
              ),
              PostcardImage(postcard: postcard, showBack: viewModel.showBack),
              sectionVerticalSpace,
              PostcardSideSelector(
                showBack: viewModel.showBack,
                onSideSelected: viewModel.selectSide,
              ),
              Expanded(child: PostcardInfoScroll(postcard: postcard)),
            ],
          ),
        );
      },
    );
  }
}
