import 'package:flutter/material.dart';
import 'package:tictactoe/responsive/responsive.dart';
import 'package:tictactoe/widgets/custome_button.dart';
import 'package:tictactoe/widgets/custome_text.dart';
import 'package:tictactoe/widgets/custome_textfiled.dart';

class JoinRoomScreen extends StatefulWidget {
  static String routeName = '/join-room';
  const JoinRoomScreen({super.key});

  @override
  State<JoinRoomScreen> createState() => _JoinRoomScreenState();
}

class _JoinRoomScreenState extends State<JoinRoomScreen> {
  final TextEditingController _gameIdController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _gameIdController.dispose();
    _nameController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Responsive(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CustomeText(
                shadows: [
                  Shadow(
                    blurRadius: 40, //
                    color: Colors.blue,
                  ),
                ],
                text: 'Join Room ',
                fontSize: 70,
              ),
              SizedBox(height: size.height * 0.08),
              CustomeTextfiled(
                controller: _nameController,
                hintText: 'Enter You Nickname',
              ),
              const SizedBox(height: 20),
              CustomeTextfiled(
                controller: _gameIdController,
                hintText: 'Enter Game ID',
              ),
              SizedBox(height: size.height * 0.05),
              CustomeButton(onTap: () {}, text: 'Create'),
            ],
          ),
        ),
      ),
    );
  }
}
