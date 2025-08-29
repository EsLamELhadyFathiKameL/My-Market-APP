import 'package:file_picker/file_picker.dart';

Future<FilePickerResult?> myCustomPickImageMethod() async {
  FilePickerResult? resuLt = await FilePicker.platform.pickFiles(
    type: FileType.image,
    allowMultiple: false,
  );
  return resuLt;
}
