import '../../domain/entities/user.dart';

extension UserListExtensions on List<User> {
  List<User> filterActive() => where((u) => u.isActive).toList();
  List<User> sortByName() {
    sort((a, b) => a.name.compareTo(b.name));
    return this;
  }
}
