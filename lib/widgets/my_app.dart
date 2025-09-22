import 'package:axnol_digital_solutons/bloc/auth/auth_bloc.dart';
import 'package:axnol_digital_solutons/bloc/profile/profile_bloc.dart';
import 'package:axnol_digital_solutons/services/auth_service.dart';
import 'package:axnol_digital_solutons/services/profile_service.dart';
import 'package:axnol_digital_solutons/widgets/auth_wrapper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => AuthBloc(AuthService()),
        ),
        BlocProvider(
          create: (context) => ProfileBloc(
            ProfileService(),
            AuthService(),
          ),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Mark Student Housing',
        theme: ThemeData(
          primaryColor: const Color(0xFF6A1B9A),
          scaffoldBackgroundColor: Colors.transparent,
        ),
        home: const AuthWrapper(),
      ),
    );
  }
}
