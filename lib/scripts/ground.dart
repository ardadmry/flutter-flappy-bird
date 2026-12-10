import 'dart:async';

import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame/flame.dart';
import 'package:flame/parallax.dart';
import 'package:okul_odev/game/assets.dart';
import 'package:okul_odev/game/conf.dart';
import 'package:okul_odev/game/mainGame.dart';

class Ground extends ParallaxComponent<MainGame>{
  @override
  FutureOr<void> onLoad() async {
    final ground = await Flame.images.load(Assets.ground);
    //size = Vector2.all(200);
    parallax = Parallax([
      ParallaxLayer(
        ParallaxImage(ground,fill: LayerFill.width)
      )
    ]);
    add(RectangleHitbox(
        position: Vector2(0, game.size.y - Config.groundHeight),
        size: Vector2(game.size.x, Config.groundHeight)));
  }

  @override
  void update(double dt) {
    super.update(dt);
    parallax?.baseVelocity.x = Config.gameSpeed;
  }
}