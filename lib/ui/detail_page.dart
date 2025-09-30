import 'dart:core';

import 'package:flutter/material.dart';
import 'package:template_quiz_mobile_si_b/models/game_model.dart';


class DetailPage extends StatelessWidget {
  final int index;
  const DetailPage({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network(GameModel.gameList[index].gameImg),
            Text(
              GameModel.gameList[index].gameName,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Row(
                      children: [
                         IconButton(onPressed: (){}, 
                    icon: Icon(Icons.favorite,
                    color: Colors.red,
                    )
                    ),
                    Text("${GameModel.gameList[index].totalLike}"),
                      ],
                    ),
            Text(
              "${GameModel.gameList[index].gamePublisher}-${GameModel.gameList[index].gamePublishDate}",
              ),
        ],
      ),
    ) 
    );
  }
}
