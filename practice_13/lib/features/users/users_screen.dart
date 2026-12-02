import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../profile/profile_screen.dart';
import '../settings/settings_model.dart';
import '../settings/settings_screen.dart';
import 'user.dart';
import 'users_model.dart';
import 'widgets/offline_banner.dart';
import 'widgets/user_tile.dart';
import 'widgets/users_error_view.dart';

class UsersScreen extends StatefulWidget {
  const UsersScreen({super.key});

  @override
  State<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends State<UsersScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) unawaited(context.read<UsersModel>().load());
    });
  }

  @override
  Widget build(BuildContext context) {
    final model = context.watch<UsersModel>();
    final city = context.watch<SettingsModel>().city;
    final shown = city == null
        ? model.items
        : model.items.where((u) => u.city == city).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Users'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const ProfileScreen()),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const SettingsScreen()),
            ),
          ),
        ],
      ),
      body: _body(model, shown),
    );
  }

  Widget _body(UsersModel model, List<User> users) {
    if (model.items.isEmpty) {
      if (model.loading) {
        return const Center(child: CircularProgressIndicator());
      }
      if (model.error != null) {
        return UsersErrorView(
          message: '${model.error}',
          onRetry: model.load,
        );
      }
    }
    return Column(
      children: [
        if (model.fromCache) OfflineBanner(onRetry: model.load),
        Expanded(
          child: ListView.builder(
            itemCount: users.length,
            itemBuilder: (context, i) => UserTile(user: users[i]),
          ),
        ),
      ],
    );
  }
}