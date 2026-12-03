import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../core/env.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  String get _buildMode {
    if (kReleaseMode) return 'release';
    if (kProfileMode) return 'profile';
    return 'debug';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: FutureBuilder<PackageInfo>(
        future: PackageInfo.fromPlatform(),
        builder: (context, snapshot) {
          final versionText = snapshot.hasData
              ? 'Version ${snapshot.data!.version} (${snapshot.data!.buildNumber})'
              : 'Loading version...';

          return ListView(
            children: [
              ListTile(
                title: const Text('App version'),
                subtitle: Text(versionText),
              ),
              ListTile(
                title: const Text('Build mode'),
                subtitle: Text(_buildMode),
              ),
              ListTile(
                title: const Text('Environment'),
                subtitle: Text(Env.name),
              ),
              ListTile(
                title: const Text('API host'),
                subtitle: Text(Env.host),
              ),
              ListTile(
                title: const Text('Open source licenses'),
                onTap: () => showLicensePage(
                  context: context,
                  applicationName: snapshot.data?.appName ?? 'Users',
                  applicationVersion: snapshot.data?.version,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}