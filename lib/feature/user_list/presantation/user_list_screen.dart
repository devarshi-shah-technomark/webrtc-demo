// lib/features/user_list/presentation/screens/user_list_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_webrtc_demo/core/di/injector.dart' show sl;
import 'package:flutter_webrtc_demo/feature/user_list/Application/user_list_cubit.dart';
import 'package:go_router/go_router.dart';

class UserListScreen extends StatelessWidget {
  const UserListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    print('users screen');
    return Scaffold(
      appBar: AppBar(title: const Text('Users')),
      body: BlocProvider(
        create: (context) => sl<UserListCubit>()..fetchUsers(),
        child: BlocBuilder<UserListCubit, UserListState>(
          builder: (context, state) {
            if (state is UserListLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is UserListLoaded) {
              return ListView.builder(
                itemCount: state.users.length,
                itemBuilder: (context, index) {
                  final user = state.users[index];
                  return ListTile(
                    leading: CircleAvatar(
                      backgroundImage: NetworkImage(user.avatar),
                    ),
                    title: Text('${user.firstName} ${user.lastName}'),
                    onTap: () {
                      // Navigate to video call with a hardcoded ID
                      context.go('/call/1234');
                    },
                  );
                },
              );
            }
            if (state is UserListError) {
              return Center(child: Text(state.error));
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
