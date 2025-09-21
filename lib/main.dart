import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'data/repositoreis/user_repository_impl.dart';
import 'data/services/api_service.dart';
import 'features/users/presentation/providers/user_provider.dart';
import 'features/users/presentation/screens/home_screen.dart';

void main() {
  final apiService = ApiService();
  final userRepository = UserRepositoryImpl(apiService);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UserProvider(userRepository)),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Profile Card',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomeScreen(),
    );
  }
}
