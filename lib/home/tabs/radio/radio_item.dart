import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../provider/radio_provider.dart';
import '../../../utils/app_color.dart';
import '../../../utils/app_styles.dart';

class RadioItem extends StatelessWidget {
  final String title;
  final String url;
  final int index;

  const RadioItem({
    super.key,
    required this.url,
    required this.title,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<RadioProvider>(
      builder: (context, provider, child) {
        bool isFav = provider.favList.contains(index);
        bool isPlaying = provider.currentPlayingUrl == url && provider.isPlaying;
        bool isMuted = provider.currentVolume == 0;

        return Container(
          margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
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
                      isFav ? Icons.favorite : Icons.favorite_border,
                      size: 30,
                    ),
                    onPressed: () {
                      provider.toggleFavorite(index);
                    },
                  ),


                  IconButton(
                    icon: Icon(
                      isPlaying ? Icons.pause : Icons.play_arrow,
                      size: 30,
                    ),
                    onPressed: () {
                      provider.play(url);
                    },
                  ),

                  //   كتم الصوت
                  IconButton(
                    icon: Icon(
                      isMuted ? Icons.volume_off : Icons.volume_up,
                      size: 30,
                    ),
                    onPressed: () {
                      provider.toggleVolume();
                    },
                  ),
                ],
              ),
                SizedBox(height: 10),
            ],
          ),
        );
      },
    );
  }
}
