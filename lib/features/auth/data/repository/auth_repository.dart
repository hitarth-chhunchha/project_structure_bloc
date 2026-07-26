import 'package:project_setup/features/auth/data/models/user_model.dart';
import 'package:project_setup/local_repository/local_repository.dart';
import 'package:project_setup/network/api_client.dart';
import 'package:project_setup/network/api_exceptions.dart';

abstract class AuthRepository {
  Future<UserModel> login({required String email, required String password});
}

class AuthRepositoryImpl implements AuthRepository {
  final ApiClient _apiClient;
  final LocalRepository _localRepository;

  AuthRepositoryImpl(this._apiClient, this._localRepository);

  @override
  Future<UserModel> login({required String email, required String password}) async {
    try {
      // 1. Fire request via the ApiClient using the RequestMethod enum
      final response = await _apiClient.request(
        path: "api/auth/login",
        method: RequestMethod.post,
        data: {
          "email": email,
          "password": password,
        },
        showLoader: true, // Automatically manages EasyLoading loader overlay
      );

      // 2. Parse response (assuming response format is {"status": true, "data": {"token": "...", "user": {...}}})
      if (response != null && response['status'] == true) {
        final data = response['data'] as Map<String, dynamic>;
        final token = data['token'] as String;
        final userJson = data['user'] as Map<String, dynamic>;
        final user = UserModel.fromJson(userJson);

        // 3. Cache token & user details locally in SharedPreferences
        await _localRepository.setData(LocalStorageKey.bearerToken, token);
        await _localRepository.setMapData(LocalStorageKey.userData, user.toJson());

        return user;
      } else {
        throw ApiException(message: response?['message'] ?? "Login failed");
      }
    } on ApiException {
      rethrow; // ApiException is already mapped inside ApiClient.request
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }
}
