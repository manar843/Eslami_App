import 'package:flutter/material.dart';
import 'package:islami_app/home/tabs/radio/radio_item.dart';
import '../../../utils/app_color.dart';
import '../../../utils/app_styles.dart';

class RadioTab extends StatefulWidget {
  const RadioTab({super.key});

  @override
  _RadioTabState createState() => _RadioTabState();
}

class _RadioTabState extends State<RadioTab> {

  int? playingRadioIndex;
  int? playingReciterIndex;

  List<int> favRadioIndexes = [];
  List<int> favReciterIndexes = [];

  List<int> radioVolumeIndexes = [];
  List<int> reciterVolumeIndexes = [];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          Image.asset('assets/images/islamiLogo.png'),
          TabBar(
            labelStyle: AppStyles.bold18Black,
            dividerHeight: 0,
            indicatorAnimation: TabIndicatorAnimation.elastic,
            indicatorSize: TabBarIndicatorSize.tab,
            indicator: BoxDecoration(
              color: AppColor.primaryColor,
              borderRadius: BorderRadius.circular(12),
            ),
            unselectedLabelStyle: AppStyles.bold16White,
            tabs: const [
              Tab(text: 'Radio'),
              Tab(text: 'Reciters'),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                ListView.separated(
                  padding: const EdgeInsets.all(11),
                  itemCount: 10,
                  separatorBuilder: (context, index) =>
                  const SizedBox(height: 22),
                  itemBuilder: (context, index) {
                    return RadioItem(
                      title: 'Radio Station ${index+1}',
                      index: index,
                      favList: favRadioIndexes,
                      volumeIndexes: radioVolumeIndexes,
                      playingIndex: playingRadioIndex,
                      onFavPressed: () {
                        setState(() {
                          favRadioIndexes.contains(index)
                              ? favRadioIndexes.remove(index)
                              : favRadioIndexes.add(index);
                        });
                      },
                      onPlayPressed: () {
                        setState(() {
                          playingRadioIndex =
                          playingRadioIndex == index ? null : index;
                        });
                      },
                      onVolumePressed: () {
                        setState(() {
                          radioVolumeIndexes.contains(index)
                              ? radioVolumeIndexes.remove(index)
                              : radioVolumeIndexes.add(index);
                        });
                      },
                    );
                  },
                ),


                ListView.separated(
                  padding: const EdgeInsets.all(11),
                  itemCount: 10,
                  separatorBuilder: (context, index) =>
                  const SizedBox(height: 22),
                  itemBuilder: (context, index) {
                    return RadioItem(
                      title: 'Reciter ${index+1}',
                      index: index,
                      favList: favReciterIndexes,
                      volumeIndexes: reciterVolumeIndexes,
                      playingIndex: playingReciterIndex,
                      onFavPressed: () {
                        setState(() {
                          favReciterIndexes.contains(index)
                              ? favReciterIndexes.remove(index)
                              : favReciterIndexes.add(index);
                        });
                      },
                      onPlayPressed: () {
                        setState(() {
                          playingReciterIndex =
                          playingReciterIndex == index ? null : index;
                        });
                      },
                      onVolumePressed: () {
                        setState(() {
                          reciterVolumeIndexes.contains(index)
                              ? reciterVolumeIndexes.remove(index)
                              : reciterVolumeIndexes.add(index);
                        });
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

