import 'dart:async';
import 'package:flutter/material.dart';
import '../../../../domain/entities/user.dart';
import '../../../../domain/repositoreis/user_repository.dart';

class UserProvider with ChangeNotifier {
  final UserRepository repository;
  List<User> _users = [];
  StreamSubscription? _streamSub;

  List<User> get users => _users;

  UserProvider(this.repository) {
    fetchUsers();
    _streamSub = Stream.periodic(Duration(seconds: 10))
        .asyncMap((_) => repository.getUsers())
        .listen((data) {
          if (_users != data) {
            _users = data;
            notifyListeners();
          }
        });
  }

  Future<void> fetchUsers() async {
    final data = await repository.getUsers();
    if (_users != data) {
      _users = data;
      notifyListeners();
    }
  }

  void addUser(User user) {
    if (!_users.contains(user)) {
      _users.add(user);
      notifyListeners();
    }
  }

  void deleteUser(String id) {
    _users.removeWhere((u) => u.id == id);
    notifyListeners();
  }

  @override
  void dispose() {
    _streamSub?.cancel();
    super.dispose();
  }
}
