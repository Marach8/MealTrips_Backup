import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:mealtrips_vendor_v2/features/auth/data/model/login_model.dart';
import 'package:mealtrips_vendor_v2/features/auth/data/repo/auth_repo.dart';
import 'package:mealtrips_vendor_v2/features/auth/data/repo/auth_repo_impl.dart';

final loginProvider = StateNotifierProvider<LoginNotifier,
    AsyncValue<LoginModel?>>((ref) {
  return LoginNotifier(ref);
});

class LoginNotifier extends StateNotifier<AsyncValue<LoginModel?>> {
  LoginNotifier(this.ref)
      : authRepository = ref.read(authRepoProvider),
        super(const AsyncData(null));

  final Ref ref;
  final AuthRepo authRepository;

  Future<void> login(String email, String password) async {
    state = const AsyncLoading();

    final response = await authRepository.login(
      email: email,
      password: password,
    );

    response.when(
      successful: (result) {
        state = AsyncData(result.data);
      },
      error: (error) {
        state = AsyncError(error, StackTrace.current);
      },
    );
  }
}
