import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:users_api/core/api/api_exception.dart';
import 'package:users_api/features/profile/profile_screen.dart';
import 'package:users_api/features/settings/settings_model.dart';
import 'package:users_api/features/users/users_model.dart';
import 'package:users_api/features/users/widgets/error_message.dart';
import 'package:users_api/features/users/widgets/users_list.dart';

import '../settings/settings_screen.dart';
import 'user.dart';

class UsersScreen extends StatelessWidget {
  const UsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bool fromCache = context.select<UsersModel, bool>((m) => m.fromCache);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Users'),
        actionsPadding: const EdgeInsets.all(8.0),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const ProfileScreen()),
              );
            },
            icon: const Icon(Icons.person),
          ),
          IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const SettingsScreen()),
              );
            },
            icon: const Icon(Icons.settings),
          ),
        ],
      ),
      body: Column(
        children: [
          if (fromCache)
            MaterialBanner(
              content: const Text('Saved data'),
              actions: [
                TextButton(
                  onPressed: context.read<UsersModel>().load,
                  child: const Text('Retry'),
                ),
              ],
            ),
          const Expanded(
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: _UsersBody(),
            ),
          ),
        ],
      ),
    );
  }
}

class _UsersBody extends StatelessWidget {
  const _UsersBody();

  @override
  Widget build(BuildContext context) {
    final UsersModel m = context.watch<UsersModel>();
    final String? city = context.watch<SettingsModel>().city;

    if (m.loading) {
      return const Center(child: CircularProgressIndicator());
    }

    final List<User> visible = city == null
        ? m.items
        : m.items.where((user) => user.address.city == city).toList();

    return switch (m.error) {
      null => UsersList(users: visible, onRefresh: m.load),
      NoConnectionException() => ErrorMessage(
        message: 'No connection.',
        onRetry: m.load,
        useFilledButton: true,
      ),
      NotFoundException() || UnauthorizedException() => const Center(
        child: Text('Not found or unauthorized.'),
      ),
      ServerException(:final int status) => ErrorMessage(
        message: 'Status: $status',
        onRetry: m.load,
      ),
      BadResponseException() => const Center(
        child: Text('Something went wrong.'),
      ),
    };
  }
}




