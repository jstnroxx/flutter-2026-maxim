import 'package:flutter/material.dart';

import '../new_user_screen.dart';
import '../user.dart';
import '../user_detail_screen.dart';

class UsersList extends StatelessWidget {
  const UsersList({super.key, required this.users, required this.onRefresh});

  final List<User> users;
  final Future<void> Function() onRefresh;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: onRefresh,
      child: Column(
        children: [
          Expanded(
            child: ListView.separated(
              itemCount: users.length,
              itemBuilder: (BuildContext context, int index) {
                final User user = users[index];
                return ListTile(
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => UserDetailScreen(user: user),
                    ),
                  ),
                  leading: CircleAvatar(child: Text(user.name[0])),
                  title: Text(user.name),
                  subtitle: Text(user.address.city),
                  trailing: Text(user.email),
                );
              },
              separatorBuilder: (_, _) => const Divider(),
            ),
          ),
          const SizedBox(height: 8),
          FilledButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const NewUserScreen()),
            ),
            child: const Text('New user'),
          ),
        ],
      ),
    );
  }
}