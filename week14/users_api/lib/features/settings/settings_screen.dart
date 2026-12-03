import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:users_api/features/auth/auth_model.dart';
import 'package:users_api/core/env.dart';
import 'settings_model.dart';
import 'package:users_api/features/users/users_model.dart';
import 'about_screen.dart';
import 'widgets/host_dialog.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final SettingsModel settings = context.watch<SettingsModel>();
    final UsersModel usr = context.watch<UsersModel>();
    final AuthModel auth = context.watch<AuthModel>();

    final Set<String> cities = usr.items.map((user) => user.address.city).toSet();
    final String? current = cities.contains(settings.city) ? settings.city : null;

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      const Text('App theme'),
                      Expanded(
                        child: SwitchListTile(
                          value: settings.dark,
                          onChanged: settings.setDark,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      const Text('Your city'),
                      const Spacer(),
                      Expanded(
                        child: DropdownButtonFormField<String?>(
                          initialValue: current,
                          items: [
                            const DropdownMenuItem(value: null, child: Text('All cities')),

                            for (final String city in cities)
                              DropdownMenuItem<String?>(value: city, child: Text(city)),
                          ],
                          onChanged: settings.setCity,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (kDebugMode)
                Card(
                  child: ListTile(
                    leading: const Text('Developer'),
                    title: const Text('API host'),
                    subtitle: Text(settings.hostOverride ?? 'unknown.com'),
                    trailing: OutlinedButton(
                      onPressed: () async {
                        final String? result = await showDialog<String>(
                          context: context,
                          builder: (BuildContext dialogContext) {
                            return HostDialog(initial: settings.hostOverride ?? Env.host);
                          },
                        );

                        if (result != null) {
                          await settings.setHostOverride(result);
                        }
                      },
                      child: const Text('Set'),
                    ),
                  ),
                ),
              OutlinedButton(
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AboutScreen()));
                },
                child: const Text('About'),
              ),
              OutlinedButton(
                onPressed: () async {
                  await auth.logout();

                  if (!context.mounted) return;

                  Navigator.popUntil(context, (route) => route.isFirst);
                },
                child: const Text('Logout'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}