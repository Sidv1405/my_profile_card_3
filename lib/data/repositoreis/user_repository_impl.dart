import '../../domain/entities/user.dart';
import '../../domain/repositoreis/user_repository.dart';
import '../models/user_model.dart';
import '../services/api_service.dart';

class UserRepositoryImpl implements UserRepository {
  final ApiService apiService;

  UserRepositoryImpl(this.apiService);

  @override
  Future<List<User>> getUsers() async {
    final data = await apiService.fetchUsers();
    return data.map((e) => UserModel.fromJson(e)).toList();
  }

  @override
  Future<void> addUser(User user) async {
    await apiService.addUser((user as UserModel).toJson());
  }

  @override
  Future<void> deleteUser(String id) async {
    await apiService.deleteUser(id);
  }
}
