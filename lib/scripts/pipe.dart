import 'dart:async';

import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame/flame.dart';
import 'package:okul_odev/game/assets.dart';
import 'package:okul_odev/game/conf.dart';
import 'package:okul_odev/game/mainGame.dart';

enum PipePosition { top, bottom }

class Pipe extends SpriteComponent with HasGameReference<MainGame>{
  Pipe({
    required this.pipePosition,
    required this.height,
  });

  @override
  final double height;
  final PipePosition pipePosition;

  @override
  FutureOr<void> onLoad() async{
    final pipeUp = await Flame.images.load(Assets.pipeUp);
    final pipeDown = await Flame.images.load(Assets.pipeDown);
    size = Vector2(70, height);

    switch (pipePosition){
      case PipePosition.top:
        position.y = 0;
        sprite = Sprite(pipeDown);
        break;
      case PipePosition.bottom:
        position.y = game.size.y - size.y - Config.groundHeight;
        sprite = Sprite(pipeUp);
        break;
    }
    add(RectangleHitbox());
  }
}