import 'dart:async';
import 'dart:math' as math;

import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame/effects.dart';
import 'package:flame/flame.dart';
import 'package:flame_audio/flame_audio.dart';
import 'package:okul_odev/game/assets.dart';
import 'package:okul_odev/game/conf.dart';
import 'package:okul_odev/game/mainGame.dart';
import 'package:okul_odev/states/stateManagement.dart';

class Bird extends SpriteAnimationComponent with HasGameReference<MainGame>, CollisionCallbacks{
  int score = 0;

  final int birdType;
  Bird({this.birdType = 0}) : super(anchor: Anchor.center);

  final double maxUpAngle = -math.pi / 12;
  final double maxDownAngle = math.pi / 6;

  bool goingDown = true;

  @override
  Future<void> onLoad() async {
    String birdPath;
    if(birdType == 1){
      birdPath = Assets.rBird;
    }else if(birdType == 2){
      birdPath = Assets.bBird;
    }else{
      birdPath = Assets.yBird;
    }

    final loadedSprites = await Flame.images.load(birdPath);
    animation = SpriteAnimation.fromFrameData(loadedSprites,
        SpriteAnimationData.sequenced(amount: 3, stepTime: 0.18, textureSize: Vector2(17, 12)));

    size = Vector2(17, 12) * 3.3;
    position = Vector2(80, game.size.y / 2 - size.y / 2);

    add(CircleHitbox());
  }

  @override
  void update(double dt) {
    super.update(dt);
    double oldPos = position.y;
    if(goingDown) position.y += Config.birdVelocity * dt;
    if(oldPos>=position.y){
      angle = maxUpAngle;
    }else{
      angle += 4 * dt;
      if (angle > maxDownAngle) {
        angle = maxDownAngle;
      }
    }
    if (position.y < 1) gameOver();
  }

  void fly(){
    goingDown = false;
    add(
      MoveByEffect(Vector2(0, Config.gravity),
          EffectController(duration: 0.19),
      onComplete: () => goingDown = true)
    );
    FlameAudio.play(Assets.flying);
  }

  @override
  void onCollisionStart(Set<Vector2> intersectionPoints, PositionComponent other) {
    gameOver();
    super.onCollisionStart(intersectionPoints, other);
  }

  void gameOver() {
    FlameAudio.play(Assets.collision);
    game.pauseEngine();
    if(score >= StateManagement.highScore) {
      StateManagement.highScore = score;
    }
    game.overlays.add('gameOver');
    game.restarted = true;
    StateManagement.gameOver = true;
  }

  void reset(){
    position = Vector2(80, game.size.y / 2 - size.y / 2);
    score = 0;
  }
}