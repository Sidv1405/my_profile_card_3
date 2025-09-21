import 'package:flutter/material.dart';
import '../../../../domain/entities/user.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';

class UserCard extends StatelessWidget {
  final User user;
  const UserCard({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: user.avatar != null
            ? Image.network(user.avatar!)
            : Icon(Icons.person),
        title: Text(user.name),
        subtitle: Text(user.email ?? ''),
        trailing: IconButton(
          icon: Icon(Icons.delete),
          onPressed: () {
            Provider.of<UserProvider>(
              context,
              listen: false,
            ).deleteUser(user.id);
          },
        ),
        onTap: () {
          // Show detail dialog
        },
      ),
    );
  }
}
