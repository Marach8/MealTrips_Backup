import 'package:mealtrips_vendor_v2/global_export.dart';

class CloudinaryRequestModel {
  File imageFile;
  String uploadPreset;

  CloudinaryRequestModel({
    required this.imageFile,
    required this.uploadPreset,
  });


  Future<FormData> toJson() async {
    return FormData.fromMap({
      'file': await MultipartFile.fromFile(
        imageFile.path,
        filename: imageFile.path.split("/").last,
      ),
      'upload_preset': uploadPreset,
    });
  }
}

