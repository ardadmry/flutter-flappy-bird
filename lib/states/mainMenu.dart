import 'package:flutter/material.dart';
import 'package:okul_odev/game/assets.dart';
import 'package:okul_odev/game/mainGame.dart';
import 'package:okul_odev/states/stateManagement.dart';

class mainMenu extends StatefulWidget {
  final MainGame game;
  static const String id = 'mainMenu';

  const mainMenu({super.key, required this.game});

  @override
  State<mainMenu> createState() => _MainMenu();
}

class _MainMenu extends State<mainMenu>{
  @override
  void initState() {
    super.initState();
    widget.game.pauseEngine();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: const Color(0xFF4ec0ca),
        body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          //const SizedBox(height: 200),
          SizedBox(
              width: 356,
              height: 96,
              child: Image.asset("assets/images/${Assets.title}",filterQuality: FilterQuality.none,fit: BoxFit.fill)
          ),
          const SizedBox(height: 100),
          GestureDetector(
            onTap: (){
              StateManagement.inMenu = false;
              StateManagement.inGame = true;
              widget.game.setupGame();
              widget.game.overlays.remove('mainMenu');
              widget.game.resumeEngine();
              widget.game.restarted = true;
            },
            child: SizedBox(
                width: 208,
                height: 116,
                child: Image.asset("assets/images/${Assets.playButton}",filterQuality: FilterQuality.none,fit: BoxFit.fill))
          ),
          const SizedBox(height: 50),
        Row( //skins
          children: [
            const SizedBox(width: 50),
            birdButton(name: 'yellow', id: 0, onTap: (){
            setState(() {
              StateManagement.selectedBird = 0;
            });
          }),
            const SizedBox(width: 50),
            birdButton(name: 'red', id: 1, onTap: (){
            setState(() {
              StateManagement.selectedBird = 1;
            });
          }),
            const SizedBox(width: 50),
            birdButton(name: 'blue', id: 2, onTap: (){
            setState(() {
              StateManagement.selectedBird = 2;
            });
          }),
          ],
        ),
        const SizedBox(height: 50),
        Row( //bg
          children: [
            const SizedBox(width: 70),
            bgButton(name: 'normal', id: 0, onTap: (){
              setState(() {
                StateManagement.selectedBg = 0;
              });
            }),
            const SizedBox(width: 30),
            bgButton(name: 'night', id: 1, onTap: () {
              setState(() {
                StateManagement.selectedBg = 1;
              });
            })
          ],
        ),
          const SizedBox(height: 50),
          Align(alignment: Alignment.bottomLeft, child: Text("©Arda Demiray 255501008",style: TextStyle(fontFamily: 'Game')))
        ],
      ),
    )
    );
  }
}

class birdButton extends StatelessWidget{
  final String name;
  final int id;
  final VoidCallback onTap;
  birdButton({super.key,required this.name,required this.id, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final selected = StateManagement.selectedBird == id;
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
          width: 69,
          height: 51,
          child: Image.asset(selected ? 'assets/images/buttons/${name}Pressed.png' : 'assets/images/buttons/${name}Box.png', filterQuality: FilterQuality.none,fit: BoxFit.fill)));
  }
}

class bgButton extends StatelessWidget{
  final String name;
  final int id;
  final VoidCallback onTap;
  bgButton({super.key,required this.name,required this.id, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final selected = StateManagement.selectedBg == id;
    return GestureDetector(
        onTap: onTap,
        child: SizedBox(
            width: 126,
            height: 114,
            child: Image.asset(selected ? 'assets/images/buttons/${name}Pressed.png' : 'assets/images/buttons/${name}Bg.png', filterQuality: FilterQuality.none,fit: BoxFit.fill)));
  }
}