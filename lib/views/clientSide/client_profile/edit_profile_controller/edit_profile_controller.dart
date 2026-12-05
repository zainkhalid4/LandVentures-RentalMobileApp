import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class ClientProfileController extends GetxController {
  /// Image Picker Function
  RxString imagePath = ''.obs;

  getImage() async {
    final ImagePicker imagePicker = ImagePicker();
    final image = await imagePicker.pickImage(source: ImageSource.gallery);
    if (image == null) {
      imagePath.value = "";
    } else {
      imagePath.value = image.path.toString();
    }
  }
}
