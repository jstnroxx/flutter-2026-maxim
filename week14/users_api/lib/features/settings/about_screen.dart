import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:users_api/core/env.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  PackageInfo info = PackageInfo(
    appName: 'Unknown',
    packageName: 'Unknown',
    version: 'Unknown',
    buildNumber: 'Unknown',
    buildSignature: 'Unknown',
    installerStore: 'Unknown',
  );

  @override
  void initState() {
    super.initState();
    _initPackageInfo();
  }

  Future<void> _initPackageInfo() async {
    final packageInfo = await PackageInfo.fromPlatform();

    setState(() {
      info = packageInfo;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListTile(
                    leading: const Text('Version'),
                    trailing: Text('${info.version} (${info.buildNumber})'),
                  ),
                ),
              ),
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(8.0),
                  child: ListTile(
                    leading: Text('Build mode'),
                    trailing: Text(kReleaseMode ? 'release' : kProfileMode ? 'profile' : 'debug'),
                  ),
                ),
              ),
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(8.0),
                  child: ListTile(
                    leading: Text('Environment name'),
                    trailing: Text(Env.name),
                  ),
                ),
              ),
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(8.0),
                  child: ListTile(
                    leading: Text('Environment host'),
                    trailing: Text(Env.host),
                  ),
                ),
              ),
              SafeArea(
                child: OutlinedButton(
                  onPressed: () {
                    showLicensePage(context: context);
                  },
                  child: const Text('Licenses'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}