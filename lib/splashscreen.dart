import 'package:expense_tracker/home_screen.dart';
import 'package:expense_tracker/sig_up.dart';
import 'package:flutter/material.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}


class _SplashscreenState extends State<Splashscreen> {
double _opacity=0.0;
@override
  void initState() {
    // TODO: implement initState
    super.initState();

    Future.delayed(const
    Duration(microseconds: 100),() {
      if(mounted)setState(() => _opacity=1.0,);
    },);

    Future.delayed(const
    Duration(seconds: 3),() {
      if(mounted){
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => SigUp(),));
      }
    },);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body:AnimatedOpacity(
        duration: const Duration(seconds: 2),
        opacity: _opacity,
        child: Column(mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(child: Image.asset("assets/logo2.png"))
          ],
        ),
      ) ,
    );
  }
}