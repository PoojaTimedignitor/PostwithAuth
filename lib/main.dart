import 'package:dummy_provider/view/auth/login_view.dart';
import 'package:dummy_provider/view/auth/register_view.dart';
import 'package:dummy_provider/view/auth/splash_view.dart';
import 'package:dummy_provider/view/home_view.dart';
import 'package:dummy_provider/view/show_all_items.dart';
import 'package:dummy_provider/view_model/auth/profile_provider.dart';
import 'package:dummy_provider/view_model/auth/register_provider.dart';
import 'package:dummy_provider/view_model/auth/login_provider.dart';
import 'package:dummy_provider/view_model/auth/token_store_provider.dart';
import 'package:dummy_provider/view_model/posts_view_model.dart';
import 'package:dummy_provider/view_model/product_create_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final  tokenProvider = TokenStoreProvider();
  await tokenProvider.getToken();

  runApp(MyApp(tokenProvider: tokenProvider));


  // runApp( MyApp(
  //
  // ));
}

class MyApp extends StatelessWidget {
  final TokenStoreProvider tokenProvider;

  const MyApp({super.key, required this.tokenProvider});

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
      child:  MaterialApp(
        debugShowCheckedModeBanner: false,
        //home: LoginView(),
        home: tokenProvider.token != null
            ? const ShowAllItemsView()
            : const SplashView(),
      ),
    );
  }
}

