import 'package:mealtrips_vendor_v2/features/auth/data/model/login_model.dart';
import 'package:mealtrips_vendor_v2/features/auth/data/model/register_model.dart';

abstract class AuthRepo {
  Future register({required RegisterModel data});
  Future<LoginModel> login({required String email, required String password});
}
