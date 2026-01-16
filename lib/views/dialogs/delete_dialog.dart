import 'package:flutter/material.dart';
import '../constants/strings.dart';
import 'alert_dialog_model.dart';

@immutable
class DeleteDialog extends AlertDialogModel<bool> {
  const DeleteDialog({required String titleOfObjectToDelete})
      : super(
    title: '${Strings.delete} $titleOfObjectToDelete?',
    message:
    '${Strings.areYouSureYouWantToDeleteThis} $titleOfObjectToDelete?',
    buttons: const {Strings.cancel: false, Strings.delete: true},
  );
}
