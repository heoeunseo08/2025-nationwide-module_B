import 'package:flutter/material.dart';
import 'dart:math' as math; // math 라이브러리 임포트

// 명시적 애니메이션을 사용하기 위해 StatefulWidget과 TickerProviderStateMixin 필요
class GrowingRotatingWidget extends StatefulWidget {
  const GrowingRotatingWidget({super.key});

  @override
  State<GrowingRotatingWidget> createState() => _GrowingRotatingWidgetState();
}

class _GrowingRotatingWidgetState extends State<GrowingRotatingWidget>
    with SingleTickerProviderStateMixin { // TickerProviderStateMixin 믹스인
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _rotationAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 1), // 애니메이션 지속 시간
      vsync: this, // vsync 설정
    );

    // 크기 애니메이션 (0.5배에서 2배로 커짐)
    _scaleAnimation = Tween<double>(begin: 0.5, end: 2.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut, // 부드러운 시작/끝 곡선 적용
      ),
    );

    // 회전 애니메이션 (0바퀴에서 1바퀴 회전)
    // RotationTransition의 turns 속성은 1.0이 한 바퀴를 의미합니다.
    _rotationAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.linear, // 일정한 속도
      ),
    );

    // 애니메이션 시작
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose(); // 위젯이 dispose될 때 컨트롤러도 해제
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('커지고 회전하는 애니메이션'),
      ),
      body: Center(
        child:
        // ScaleTransition과 RotationTransition을 중첩하여 사용
        ScaleTransition(
          scale: _scaleAnimation,
          child: RotationTransition(
            turns: _rotationAnimation,
            child: Container(
              width: 100,
              height: 100,
              color: Colors.blue,
              child: const Center(
                child: Text(
                  'Hello',
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
