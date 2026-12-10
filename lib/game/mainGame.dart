import 'dart:async';
import 'dart:ui';

import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flame_audio/flame_audio.dart';
import 'package:flutter/cupertino.dart';
import 'package:okul_odev/game/assets.dart';
import 'package:okul_odev/game/conf.dart';
import 'package:okul_odev/scripts/background.dart';
import 'package:okul_odev/scripts/bird.dart';
import 'package:okul_odev/scripts/ground.dart';
import 'package:okul_odev/scripts/pipeGroup.dart';
import 'package:okul_odev/states/stateManagement.dart';
import 'package:flutter/painting.dart';

class MainGame extends FlameGame with TapCallbacks,HasCollisionDetection{
  bool restarted = false;
  late Bird bird;
  late TextComponent score;
  TimerComponent interval = TimerComponent(period: Config.pipeTime,repeat: true);

  @override
  FutureOr<void> onLoad() async{
    setupGame();
    interval.timer.onTick = () {
      if(StateManagement.inGame){
        add(PipeGroup());
      }
    };
    await FlameAudio.audioCache.loadAll([
      Assets.flying,
      Assets.collision,
      Assets.point,
    ]);
  }
  void setupGame(){
    final existingBg = children.whereType<Background>();
    final existingGround = children.whereType<Ground>();
    final existingBird = children.whereType<Bird>();
    final existingScore = children.whereType<TextComponent>();
    final existingPipes = children.whereType<PipeGroup>();
    removeAll(existingBg);
    removeAll(existingGround);
    removeAll(existingBird);
    removeAll(existingScore);
    removeAll(existingPipes);

    addAll([
      Background(bgType: StateManagement.selectedBg),
      Ground(),
      bird = Bird(birdType: StateManagement.selectedBird),
      score = buildScore(),
    ]);

    bird.reset();
  }

  TextComponent buildScore(){
    return TextComponent(
      position: Vector2(size.x / 2, size.y / 2 * 0.2),
      anchor: Anchor.center,
      priority: 10,
      textRenderer: TextPaint(
        style: TextStyle(
          fontSize: 40,fontWeight: FontWeight.bold, fontFamily: 'Game'),
      ),
    );
  }

  @override
  void update(double dt) {
    super.update(dt);
    interval.update(dt);

    score.text = 'Score: ${bird.score}';
  }

  @override
  void onTapDown(TapDownEvent event) {
    bird.fly();
    super.onTapDown(event);
  }
}