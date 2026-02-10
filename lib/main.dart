
import 'package:dummy_provider/view/auth/login_view.dart';
import 'package:dummy_provider/view/auth/splash_view.dart';
import 'package:dummy_provider/view_model/auth/profile_provider.dart';
import 'package:dummy_provider/view_model/auth/register_provider.dart';
import 'package:dummy_provider/view_model/auth/login_provider.dart';
import 'package:dummy_provider/view_model/auth/token_store_provider.dart';
import 'package:dummy_provider/view_model/posts_view_model.dart';
import 'package:dummy_provider/view_model/product_create_view_model.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';

// Future<void> main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   final tokenProvider = TokenStoreProvider();
//    final accessToken = await tokenProvider.getToken();
//   runApp(MyApp(accessToken: accessToken));
// }

void main ()async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
 // final String? accessToken;

  const MyApp({super.key, });

  @override
  Widget build(BuildContext context) {
    return  MultiProvider(
      providers :[
        ChangeNotifierProvider(create: (context)=> PostsProvider()),
        ChangeNotifierProvider(create: (context)=> RegisterProvider()),
        ChangeNotifierProvider(create: (context)=> LoginProvider()),
        ChangeNotifierProvider(create: (context)=> ProfileProvider()),
        ChangeNotifierProvider(create: (context)=> TokenStoreProvider()),
        ChangeNotifierProvider(create: (context)=> ProductCreateProvider()),
       ],
      child:  const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: SplashView(),
        //home: accessToken != null ? const SplashView() : const LoginView(),
      ),
    );
  }
}

