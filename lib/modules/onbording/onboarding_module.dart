import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class BoardingModel {
  final String image;
  final String title;
  final String body;

  BoardingModel(this.image, this.title, this.body);
}

Widget bulidBoardinItem(BoardingModel model) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
            child: Image(
          image: NetworkImage(model.image),
        )),
        SizedBox(
          height: 20,
        ),
        Text(
          '${model.title}',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
        ),
        SizedBox(
          height: 5,
        ),
        Text(
          '${model.body}',
          style: TextStyle(fontSize: 16, color: Colors.grey[700]),
        ),
      ],
    );
