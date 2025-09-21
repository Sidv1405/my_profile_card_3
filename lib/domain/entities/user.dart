import 'package:equatable/equatable.dart';

class User extends Equatable {
  final String id;
  final String name;
  final String? email;
  final String? avatar;
  final bool isActive;

  const User({
    required this.id,
    required this.name,
    this.email,
    this.avatar,
    this.isActive = true,
  });

  @override
  List<Object?> get props => [id, name, email, avatar, isActive];

  User copyWith({
    String? id,
    String? name,
    String? email,
    String? avatar,
    bool? isActive,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      avatar: avatar ?? this.avatar,
      isActive: isActive ?? this.isActive,
    );
  }
}
