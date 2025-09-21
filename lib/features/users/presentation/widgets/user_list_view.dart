import 'package:flutter/material.dart';
import 'package:my_profile_card_3/core/utils/extensions.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';
import 'user_card.dart';

class UserListView extends StatelessWidget {
  const UserListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<UserProvider>(
      builder: (_, provider, _) {
        var activeUsers = provider.users.filterActive().sortByName();
        return ListView.builder(
          itemCount: activeUsers.length,
          itemBuilder: (_, index) => UserCard(user: activeUsers[index]),
        );
      },
    );
  }
}
