import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:mealtrips_vendor_v2/core/config/exception/mealtrips_exception.dart';
import 'package:mealtrips_vendor_v2/core/config/generic_model.dart';
import 'package:mealtrips_vendor_v2/core/config/services/exports.dart';
import 'package:mealtrips_vendor_v2/core/config/services/network_service/exports.dart';
import 'package:mealtrips_vendor_v2/features/auth/data/model/login_model.dart';
import 'package:mealtrips_vendor_v2/features/auth/data/model/register_model.dart';
import 'package:mealtrips_vendor_v2/features/auth/data/repo/auth_repo.dart';
import 'package:mealtrips_vendor_v2/shared/utils/constants/app_constants.dart';

final authRepoProvider = Provider<AuthRepo>((ref) {
  final networkService = ref.read(networkServiceProvider);
  return AuthRepoImpl(networkService);
});

class AuthRepoImpl implements AuthRepo {
  AuthRepoImpl(this.networkService);

  final NetworkService networkService;

  @override
  Future<ApiResponse<GenericResponseModel>> register(
      {required RegisterModel data}) async {
    try {
      final response =
          await networkService.post(AppConstants.REGISTER, data: data.toJson());

      return Successful(
        data: GenericResponseModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    }
  }

  @override
  Future<ApiResponse<LoginModel>> login(
      {required String email, required String password}) async {
    try {
      final response = await networkService.post(
        AppConstants.LOGIN,
        data: {},
      );

      return Successful(data: response.data);
    } catch (e) {
      return Error(
        error: MealTripsException.getException(e),
      );
    }
  }
}
