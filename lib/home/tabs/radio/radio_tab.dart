import 'package:flutter/material.dart';
import 'package:islami_app/API/api_manager.dart';
import 'package:islami_app/home/tabs/radio/radio_item.dart';
import 'package:islami_app/model/RadioResponse.dart';
import 'package:islami_app/model/RecitersResponse.dart';
import 'package:islami_app/provider/radio_provider.dart';
import 'package:provider/provider.dart';

import '../../../utils/app_color.dart';
import '../../../utils/app_styles.dart';

class RadioTab extends StatefulWidget {
  const RadioTab({super.key});

  @override
  State<RadioTab> createState() => _RadioTabState();
}

class _RadioTabState extends State<RadioTab> {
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
              ///radio
                FutureBuilder<RadioResponse>(
                  future: ApiManger.getRadio(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(
                        child: CircularProgressIndicator(color:AppColor.primaryColor),
                      );
                    } else if (snapshot.hasError) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('Error loading radios',style:AppStyles.bold22primary),
                            ElevatedButton(
                              onPressed: () {
                                // refresh
                                ApiManger.getRadio();
                                setState(() {

                                });
                              },
                              child:   Text('Try Again'),
                            ),
                          ],
                        ),
                      );
                    }
                ///todo:server
                    final radios = snapshot.data?.radios ?? [];

                    if (radios.isEmpty) {
                      return const Center(child: Text('No radios found.'));
                    }
                   //is ok
                    return ChangeNotifierProvider(
                      create: (_) => RadioProvider(),
                      child: Consumer<RadioProvider>(
                        builder: (context, provider, _) {
                          return ListView.separated(
                            padding:   EdgeInsets.symmetric(vertical: 5,horizontal: 3),
                            itemCount: radios.length,
                            separatorBuilder: (context, index) =>
                              SizedBox(height: 12),
                            itemBuilder: (context, index) {
                              final radio = radios[index];
                              return RadioItem(
                                title: radio.name ?? 'Unknown Radio',
                                url: radio.url ?? '',
                                index: index,
                              );
                            },
                          );
                        },
                      ),
                    );
                  },
                ),

                ///reciters
                FutureBuilder<RecitersResponse>(
                  future: ApiManger.getReciter(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(
                        child: CircularProgressIndicator(color:AppColor.primaryColor),
                      );
                    }
                    else if (snapshot.hasError) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('Error loading radios',style:AppStyles.bold22primary),
                            ElevatedButton(
                              onPressed: () {
                                // refresh
                                ApiManger.getReciter();
                                setState(() {

                                });
                              },
                              child:   Text('Try Again'),
                            ),
                          ],
                        ),
                      );
                    }
                    ///todo:server
                    final reciters = snapshot.data?.reciters ?? [];

                    if (reciters.isEmpty) {
                      return const Center(child: Text('No radios found.'));
                    }
                    //is ok
                    return ChangeNotifierProvider(
                      create: (_) => RadioProvider(),
                      child: Consumer<RadioProvider>(
                        builder: (context, provider, _) {
                          return ListView.separated(
                            padding:   EdgeInsets.symmetric(vertical: 5,horizontal: 3),
                            itemCount: reciters.length,
                            separatorBuilder: (context, index) =>
                                SizedBox(height: 12),
                            itemBuilder: (context, index) {
                              final reciter  = reciters[index] ;
                              return RadioItem(
                                title: reciter.name ?? 'Unknown reciter',
                                url: '${reciter.moshaf![0].server}001.mp3',
                                index: index,
                              );
                            },
                          );
                        },
                      ),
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
