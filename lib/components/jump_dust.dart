import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class JumpDust extends CircleComponent {
  JumpDust({required Vector2 position})
    : super(
        radius: 5,
        position: position,
        paint: Paint()..color = const Color(0xFF6D6253),
      );

  double _age = 0;

  @override
  void update(double dt) {
    super.update(dt);
    _age += dt;
    radius = 5 + 14 * _age;
    paint.color = Color.fromRGBO(
      109,
      98,
      83,
      (1 - _age / 0.25).clamp(0.0, 1.0),
    );
    if (_age >= 0.25) removeFromParent();
  }
}
