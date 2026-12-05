
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:postkeeper/data/constants.dart';
import 'package:postkeeper/data/models/location.dart';
import 'package:postkeeper/data/models/person.dart';
import 'package:postkeeper/data/models/postcard.dart';
import 'package:postkeeper/data/models/postcard_change_event.dart';
import 'package:postkeeper/data/models/postcard_draft.dart';
import 'package:postkeeper/data/repositories/person_repository.dart';
import 'package:postkeeper/data/repositories/postcard_repository.dart';
import 'package:postkeeper/enums.dart';
import 'package:postkeeper/l10n/app_localizations.dart';
import 'package:postkeeper/ui/core/layout.dart';
import 'package:postkeeper/ui/core/secondary_view_layout.dart';
import 'package:postkeeper/ui/style.dart';

import 'postcard_edit_details.dart';
import 'postcard_edit_images.dart';
import 'postcard_edit_steps.dart';

class _AmbiguousPersonName implements Exception {}

class PostcardEditViewModel extends ChangeNotifier {
  PostcardEditViewModel({
    required this._repository,
    required PersonRepository personRepository,
    this.onChanged,
    Postcard? postcard,
    Future<XFile?> Function(ImageSource)? pickImage,
  }) : pickImage =
           pickImage ??
           ((source) => ImagePicker().pickImage(
             source: source,
             requestFullMetadata: false,
           )),
       _personRepository = personRepository,
       _postcard = postcard,
       people = personRepository.getAllUsers(),
       titleController = TextEditingController(text: postcard?.title ?? ''),
       notesController = TextEditingController(text: postcard?.notes ?? ''),
       senderController = TextEditingController(
         text: postcard?.sender.name ?? '',
       ),
       recipientController = TextEditingController(
         text: postcard?.recipient.name ?? '',
       ),
       sender = postcard?.sender,
       recipient = postcard?.recipient,
       sentAt = postcard?.sentAt,
       receivedAt = postcard?.receivedAt,
       sendFrom = postcard?.sendFrom,
       sendTo = postcard?.sendTo;

  final PersonRepository _personRepository;
  final ValueChanged<PostcardChangeEvent>? onChanged;
  bool? _saving;
  bool get saving => _saving == true;
  set saving(bool value) => _saving = value;
  bool? _preparingSave;
  bool get preparingSave => _preparingSave == true;
  set preparingSave(bool value) => _preparingSave = value;
  bool? _disposed;

  bool beginPreparingSave() {
    if (saving || preparingSave) return false;
    preparingSave = true;
    notifyListeners();
    return true;
  }

  void endPreparingSave() {
    if (_disposed == true) return;
    preparingSave = false;
    notifyListeners();
  }

  Future<void> resolveEnteredPeople() async {
    final candidates = await _personRepository.getAllUsers();
    Person? match(Person? selected, String text) {
      if (selected != null && selected.id != dummyPersonId) return selected;
      final name = text.trim();
      if (name.isEmpty) return null;
      final matches = candidates.where((person) => person.name.trim() == name).toList();
      if (matches.length > 1) throw _AmbiguousPersonName();
      return matches.firstOrNull;
    }
    sender = match(sender, senderController.text);
    recipient = match(recipient, recipientController.text);
  }

  Future<Postcard> save({bool addSenderLocation = false, bool addRecipientLocation = false}) async {
    if (saving) throw StateError('Save already in progress');
    saving = true;
    notifyListeners();
    try {
      final before = postcard == null ? null : await _repository.getPostcardById(postcard!.id);
      final saved = await _repository.savePostcard(PostcardDraft(
        id: postcard?.id, orientation: orientation,
        title: titleController.text, notes: notesController.text,
        sender: sender, recipient: recipient,
        senderName: senderController.text, recipientName: recipientController.text,
        addSenderLocation: addSenderLocation, addRecipientLocation: addRecipientLocation,
        sendFrom: sendFrom, sendTo: sendTo,
        sentAt: sentAt, receivedAt: receivedAt,
        frontImage: frontImage, backImage: backImage,
        removeFrontImage: isImageRemoved(false), removeBackImage: isImageRemoved(true),
      ));
      final event = PostcardChangeEvent.fromSaved(before, saved);
      if (event != null) onChanged?.call(event);
      return saved;
    } finally {
      if (_disposed != true) { saving = false; notifyListeners(); }
    }
  }

  final Future<XFile?> Function(ImageSource) pickImage;
  PostcardOrientation? _orientation;
  PostcardOrientation get orientation =>
      _orientation ?? postcard?.orientation ?? PostcardOrientation.landscape;

  void toggleOrientation() {
    _orientation = orientation == PostcardOrientation.landscape
        ? PostcardOrientation.portrait
        : PostcardOrientation.landscape;
    notifyListeners();
  }

  bool? _frontRemoved;
  bool? _backRemoved;
  bool isImageRemoved(bool back) =>
      (back ? _backRemoved : _frontRemoved) == true;

  void removeImage({required bool back}) {
    if (back) {
      backImage = null;
      _backRemoved = true;
    } else {
      frontImage = null;
      _frontRemoved = true;
    }
    notifyListeners();
  }

  Uint8List? frontImage;
  Uint8List? backImage;
  bool importingImage = false;

  bool hasImage(bool back) =>
      (back ? backImage : frontImage) != null ||
      (!isImageRemoved(back) &&
          (back ? postcard?.backImagePath : postcard?.frontImagePath)?.isNotEmpty ==
              true);

  void setImportingImage(bool value) {
    importingImage = value;
    notifyListeners();
  }

  void replaceImage(Uint8List bytes, {required bool back}) {
    if (back) {
      backImage = bytes;
    } else {
      frontImage = bytes;
    }
    notifyListeners();
  }

  final Future<List<Person>> people;
  final TextEditingController titleController;
  final TextEditingController notesController;
  final TextEditingController senderController;
  final TextEditingController recipientController;
  Person? sender;
  Person? recipient;
  DateTime? sentAt;
  DateTime? receivedAt;
  Location? sendFrom;
  Location? sendTo;

  void selectPerson(Person person, {required bool sending}) {
    if (sending) {
      sender = person;
      senderController.text = person.name;
    } else {
      recipient = person;
      recipientController.text = person.name;
    }
    notifyListeners();
  }

  void editPersonName(String name, {required bool sending}) {
    if (sending) {
      if (sender?.name == name) return;
      sender = null;
    } else {
      if (recipient?.name == name) return;
      recipient = null;
    }
    notifyListeners();
  }

  void selectDate(DateTime date, {required bool sending}) {
    if (sending) {
      sentAt = date;
    } else {
      receivedAt = date;
    }
    notifyListeners();
  }

  void selectLocation(Location location, {required bool sending}) {
    if (sending) {
      sendFrom = location;
    } else {
      sendTo = location;
    }
    notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    titleController.dispose();
    notesController.dispose();
    senderController.dispose();
    recipientController.dispose();
    super.dispose();
  }

  final PostcardRepository _repository;
  final Postcard? _postcard;

  PostcardRepository get repository => _repository;
  Postcard? get postcard => _postcard;

  bool _showBack = false;
  bool get showBack => _showBack;

  void selectSide(bool showBack) {
    if (_showBack == showBack) return;
    _showBack = showBack;
    notifyListeners();
  }

  int _currentStep = 0;

  int get currentStep => _currentStep;
  bool get isDetailsStep => _currentStep == 1;

  void selectStep(int step) {
    if (step < 0 || step > 1 || _currentStep == step) return;
    _currentStep = step;
    notifyListeners();
  }

  void nextStep() => selectStep(1);
}

class PostcardEditView extends StatelessWidget {
  const PostcardEditView({super.key, required this.viewModel});

  final PostcardEditViewModel viewModel;

  Future<void> _importImage(BuildContext context, ImageSource source) async {
    if (viewModel.importingImage) return;
    final back = viewModel.showBack;
    viewModel.setImportingImage(true);
    try {
      final file = await viewModel.pickImage(source);
      if (file == null || !context.mounted) return;
      final bytes = await file.readAsBytes();
      if (!context.mounted) return;
      if (viewModel.hasImage(back)) {
        final l10n = AppLocalizations.of(context);
        final replace = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            key: const ValueKey('postcard-edit-replace-dialog'),
            title: Text(l10n.postcardEditReplaceImage),
            content: Text(l10n.postcardEditReplaceImageMessage),
            actions: [
              TextButton(
                key: const ValueKey('postcard-edit-replace-cancel'),
                onPressed: () => Navigator.pop(context, false),
                child: Text(
                  MaterialLocalizations.of(context).cancelButtonLabel,
                ),
              ),
              TextButton(
                key: const ValueKey('postcard-edit-replace-confirm'),
                onPressed: () => Navigator.pop(context, true),
                child: Text(l10n.postcardEditReplaceImage),
              ),
            ],
          ),
        );
        if (replace != true || !context.mounted) return;
      }
      viewModel.replaceImage(bytes, back: back);
    } on PlatformException catch (_) {
      if (context.mounted) _showImportError(context);
    } on MissingPluginException catch (_) {
      if (context.mounted) _showImportError(context);
    } catch (_) {
      if (context.mounted) _showImportError(context);
    } finally {
      if (context.mounted) viewModel.setImportingImage(false);
    }
  }

  Future<bool> _askAddAddress(BuildContext context, {required bool sending}) async {
    final location = sending ? viewModel.sendFrom : viewModel.sendTo;
    final person = sending ? viewModel.sender : viewModel.recipient;
    final name = (sending ? viewModel.senderController.text : viewModel.recipientController.text).trim();
    if (location == null || location.id == dummyLocationId || name.isEmpty) return false;
    final current = person == null || person.id == dummyPersonId
        ? null : await viewModel._personRepository.getPersonById(person.id);
    if (!context.mounted) return false;
    if (current?.locations.any((item) => item.id == location.id ||
        (item.googlePlaceId != null && item.googlePlaceId == location.googlePlaceId)) == true) {
      return false;
    }
    final l10n = AppLocalizations.of(context);
    return await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        key: ValueKey(sending ? 'postcard-add-sender-address-dialog' : 'postcard-add-recipient-address-dialog'),
        title: Text(sending ? l10n.postcardEditAddSenderAddressTitle : l10n.postcardEditAddRecipientAddressTitle),
        content: Text(l10n.postcardEditAddAddressMessage(name, location.name)),
        actions: [
          TextButton(
            key: ValueKey(sending ? 'postcard-add-sender-address-no' : 'postcard-add-recipient-address-no'),
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.postcardEditAddressNo),
          ),
          TextButton(
            key: ValueKey(sending ? 'postcard-add-sender-address-yes' : 'postcard-add-recipient-address-yes'),
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.postcardEditAddressYes),
          ),
        ],
      ),
    ) ?? false;
  }

  Future<void> _save(BuildContext context) async {
    if (!viewModel.beginPreparingSave()) return;
    try {
      await viewModel.resolveEnteredPeople();
      if (!context.mounted) return;
      final addSender = await _askAddAddress(context, sending: true);
      if (!context.mounted) return;
      final addRecipient = await _askAddAddress(context, sending: false);
      if (!context.mounted) return;
      final saved = await viewModel.save(addSenderLocation: addSender, addRecipientLocation: addRecipient);
      if (context.mounted) context.pop(saved);
    } on _AmbiguousPersonName catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context).postcardEditAmbiguousPerson)),
        );
      }
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context).postcardEditSaveError)),
        );
      }
    } finally {
      viewModel.endPreparingSave();
    }
  }

  void _showImportError(BuildContext context) => ScaffoldMessenger.of(context)
      .showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context).postcardEditImageError),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, _) {
        final String title = viewModel.isDetailsStep
            ? l10n.postcardEditDetailsTitle
            : l10n.postcardEditImagesTitle;

        return SecondaryViewLayout(
          title: title,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              PostcardEditSteps(
                currentStep: viewModel.currentStep,
                onStepSelected: (step) {
                  FocusManager.instance.primaryFocus?.unfocus();
                  viewModel.selectStep(step);
                },
              ),
              sectionVerticalSpace,
              Expanded(
                child: viewModel.isDetailsStep
                    ? PostcardEditDetails(viewModel: viewModel)
                    : PostcardEditImages(
                        postcard: viewModel.postcard,
                        orientation: viewModel.orientation,
                        onToggleOrientation: viewModel.toggleOrientation,
                        hasImage: viewModel.hasImage(viewModel.showBack),
                        onRemoveImage: () => viewModel.removeImage(back: viewModel.showBack),
                        showBack: viewModel.showBack,
                        onSideSelected: viewModel.selectSide,
                        image: viewModel.showBack
                            ? viewModel.backImage
                            : viewModel.frontImage,
                        importing: viewModel.importingImage,
                        onCamera: () =>
                            _importImage(context, ImageSource.camera),
                        onGallery: () =>
                            _importImage(context, ImageSource.gallery),
                      ),
              ),
              sectionVerticalSpace,
              SizedBox(
                height: 52,
                child: TextButton(
                  key: const ValueKey('postcard-edit-action'),
                  style: primaryActionStyle,
                  onPressed: viewModel.saving || viewModel.preparingSave || viewModel.importingImage
                      ? null
                      : viewModel.isDetailsStep
                      ? () => _save(context)
                      : viewModel.nextStep,
                  child: Text(
                    viewModel.isDetailsStep
                        ? l10n.postcardEditSave
                        : l10n.postcardEditNext,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
