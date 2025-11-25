import 'package:dummy_provider/view_model/service/splash_services.dart';
import 'package:flutter/material.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {

  SplashServices service = SplashServices();

  @override
  void initState() {
    super.initState();
    //service.checkAuthentication(context);
    Future.delayed(Duration.zero, () {
      service.checkAuthentication(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('Splash Screen'),),
    );
  }
}
