import 'package:flutter/material.dart';
import '../fooderlich_theme.dart';
import 'circle_image.dart';

class AuthorCard extends StatefulWidget {
// 1
  final String? authorName;
  final String? title;
  final ImageProvider? imageProvider;
  const AuthorCard({
    Key? key,
    this.authorName,
    this.title,
    this.imageProvider,
  }) : super(key: key);

  @override
  State<AuthorCard> createState() => _AuthorCardState();
}

class _AuthorCardState extends State<AuthorCard> {
// 2
  bool _isFavorited = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
// 1
          Row(children: [
            CircleImage(imageProvider: widget.imageProvider, imageRadius: 28),
// 2
            const SizedBox(width: 8),
// 3
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.authorName!,
                  style: FooderlichTheme.lightTextTheme.titleLarge,
                ),
                Text(
                  widget.title!,
                  style: FooderlichTheme.lightTextTheme.displaySmall,
                )
              ],
            ),
          ]),
          /*
          IconButton(
            color: Colors.grey[400],
            iconSize: 30,
            onPressed: () {
              const snackBar = SnackBar(content: Text('Press Favorite'));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            },
            icon: const Icon(Icons.favorite_border),
          ),
          */
          IconButton(
// 1
            icon: Icon(_isFavorited ? Icons.favorite : Icons.favorite_border),
            iconSize: 30,
// 2
            color: Colors.red[400],
            onPressed: () {
// 3
              setState(() {
                _isFavorited = !_isFavorited;
              });
            },
          ),
        ],
      ),
    );
  }
}
