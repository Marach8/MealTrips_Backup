import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mealtrips_vendor_v2/core/config/config.dart';
import 'package:mealtrips_vendor_v2/features/auth/data/model/login_model.dart';
import 'package:mealtrips_vendor_v2/features/auth/data/model/register_model.dart';
import 'package:mealtrips_vendor_v2/features/auth/data/repo/auth_repo.dart';
import 'package:mealtrips_vendor_v2/shared/shared.dart';

final authRepoProvider = Provider<AuthRepo>((ref) {
  return AuthRepoImpl();
});

class AuthRepoImpl implements AuthRepo {
  final _api = locator<NetworkService>();

  @override
  Future register({required RegisterModel data}) async {
    try {
      final res =
          await _api.post(endpoint: AppConstants.REGISTER, body: data.toJson());
      if (res.statusCode == 200) {
        // TODO: Registration LOGIC
      }
    } catch (e) {
      // TODO: Display Error with a snackbar
    }
  }

  @override
  Future<LoginModel> login(
      {required String email, required String password}) async {
    try {
      final res = await _api.post(endpoint: AppConstants.LOGIN, body: {
        'email': email,
        'password': password,
      });
      final data = LoginModel.fromJson(res.data);

      if (res.statusCode == 200) {
        return data;
      } else {
        throw Exception(data.message);
      }
    } catch (e) {
      // TODO: Display Error with a snackbar
      throw Exception();
    }
  }
}
