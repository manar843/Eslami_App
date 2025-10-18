import 'package:flutter/material.dart';

import '../../../utils/app_color.dart';
import '../../../utils/app_styles.dart';

class RadioItem extends StatelessWidget {
  final String title;
  final int index;
  final List<int> favList;
  final List<int> volumeIndexes;
  final int? playingIndex;
  final VoidCallback onFavPressed;
  final VoidCallback onPlayPressed;
  final VoidCallback onVolumePressed;

  const RadioItem({
    super.key,
    required this.title,
    required this.index,
    required this.favList,
    required this.volumeIndexes,
    required this.playingIndex,
    required this.onFavPressed,
    required this.onPlayPressed,
    required this.onVolumePressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColor.primaryColor,
        borderRadius: BorderRadius.circular(12),
        image: const DecorationImage(
          image: AssetImage('assets/images/mos2.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: Column(
        children: [
          const SizedBox(height: 10),
          Text(title, style: AppStyles.bold18Black),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              IconButton(
                icon: Icon(
                  favList.contains(index)
                      ? Icons.favorite
                      : Icons.favorite_border,
                  size: 30,
                ),
                onPressed: onFavPressed,
              ),


              IconButton(
                icon: Icon(
                  playingIndex == index
                      ? Icons.pause
                      : Icons.play_arrow,
                  size: 30,
                ),
                onPressed: onPlayPressed,
              ),


              IconButton(
                icon: Icon(
                  volumeIndexes.contains(index)
                      ? Icons.volume_up
                      : Icons.volume_off,
                  size: 30,
                ),
                onPressed: onVolumePressed,
              ),
            ],
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}