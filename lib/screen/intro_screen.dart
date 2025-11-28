import 'dart:math';

import 'package:flutter/material.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen>
    with TickerProviderStateMixin {
  late final AnimationController logocontroller;
  late final AnimationController textcontroller;
  late final AnimationController subtextcontroller;

  late final Animation<double> size;
  late final Animation<double> span;

  @override
  void initState() {
    super.initState();
    logocontroller = AnimationController(
      duration: Duration(milliseconds: 800),
      vsync: this,
    );

    textcontroller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 800),
    );

    subtextcontroller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 700),
    );

    size = Tween<double>(begin: 0.0, end: 1.1).animate(
      CurvedAnimation(
        parent: logocontroller,
        curve: Curves.easeIn,
      ),
    );

    span = Tween<double>(begin: 0.25, end: 0.0).animate(
      CurvedAnimation(
        parent: logocontroller,
        curve: Curves.linear,
      ),
    );

    logocontroller.forward().then((_) {
      textcontroller.forward().then((_) {
        subtextcontroller.forward().then((_) {});
      });
    });
  }

  @override
  void dispose() {
    super.dispose();
    logocontroller.dispose();
    textcontroller.dispose();
    subtextcontroller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xff5D2FD4),
        body: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ScaleTransition(
                    scale: size,
                    child: RotationTransition(
                      turns: span,
                      child: Image.asset("assets/images/simbol-white.png"),
                    ),
                  ),
                  SizedBox(
                    width: 15,
                  ),
                  SizeTransition(
                    sizeFactor: CurvedAnimation(
                      parent: textcontroller,
                      curve: Curves.easeOut,
                    ),
                    axis: Axis.horizontal,
                    axisAlignment: -1,
                    child: Text(
                      "Connext Chat",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 35,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 10,
              ),
              Text(
                "언제 언디서든 안정적인 근무 환경을 위해",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
