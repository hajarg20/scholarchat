import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scholarchat/bloc_observer.dart';
import 'package:scholarchat/blocs/bloc/auth_bloc.dart';
import 'package:scholarchat/cuibts/auth_cuibt/cubit/auth_cubit.dart';
import 'package:scholarchat/cuibts/chat_cuibt/chat_cubit.dart';
import 'package:scholarchat/firebase_options.dart';
import 'package:scholarchat/pages/chat_page.dart';
import 'package:scholarchat/pages/log_in_page.dart';
import 'package:scholarchat/pages/register_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  Bloc.observer = SimpleBlocObserver();

  runApp(const ScholarChat());
}

class ScholarChat extends StatelessWidget {
  const ScholarChat({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AuthCubit()),
        BlocProvider(create: (context) => ChatCubit()),
        BlocProvider(create: (context) => AuthBloc()),
      ],
      child: MaterialApp(
        routes: {
          LogInScreen.id: (context) => LogInScreen(),
          RegisterPage.id: (context) => RegisterPage(),
          ChatPage.id: (context) => ChatPage(),
        },
        debugShowCheckedModeBanner: false,
        initialRoute: LogInScreen.id,
      ),
    );
  }
}
