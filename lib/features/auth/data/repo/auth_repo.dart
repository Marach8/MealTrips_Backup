import 'package:mealtrips_vendor_v2/core/config/generic_model.dart';
import 'package:mealtrips_vendor_v2/core/config/services/api_response.dart';
import 'package:mealtrips_vendor_v2/features/auth/data/model/login_model.dart';
import 'package:mealtrips_vendor_v2/features/auth/data/model/register_model.dart';

abstract class AuthRepo {
  Future<ApiResponse<GenericResponseModel>> register(
      {required RegisterModel data});
  Future<ApiResponse<LoginModel>> login(
      {required String email, required String password});
}
