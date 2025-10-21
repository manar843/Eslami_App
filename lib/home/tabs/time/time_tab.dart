import 'package:auto_size_text/auto_size_text.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:islami_app/model/AzkarModel.dart';
import 'package:islami_app/utils/app_color.dart';

import '../../../API/api_manager.dart';
import '../../../model/TimeResponse.dart';
import '../../../utils/app_styles.dart';
import 'azkar_detail_screen.dart';

class TimeTab extends StatefulWidget {
  const TimeTab({super.key});

  @override
  State<TimeTab> createState() => _TimeTabState();
}

class _TimeTabState extends State<TimeTab> {
  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Image.asset('assets/images/islamiLogo.png'),
          FutureBuilder<TimeResponse>(
            future: ApiManger.getTime(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(
                  child: CircularProgressIndicator(
                    color: AppColor.primaryColor,
                  ),
                );
              } else if (snapshot.hasError) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Error loading radios',
                        style: AppStyles.bold22primary,
                      ),
                      ElevatedButton(
                        onPressed: () {
                          // refresh
                          ApiManger.getTime();
                          setState(() {});
                        },
                        child: Text('Try Again'),
                      ),
                    ],
                  ),
                );
              }

              ///todo:server
              TimeResponse data = snapshot.data!;
              Map<String, dynamic> time = data.data!.timings!.toJson();
              //is ok
              return Container(
                margin: EdgeInsets.all(8),
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColor.primaryColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Row(
                       mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          child: AutoSizeText(
                            '${data.data?.date?.hijri?.day ?? ''} '
                            '${data.data?.date?.hijri?.month?.en?.substring(0, 3) ?? ''}, '
                            '${data.data?.date?.hijri?.year ?? ''}',
                            style: AppStyles.bold18Black,

                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Expanded(
                          child: AutoSizeText(
                            textAlign:TextAlign.center ,
                            "Pray Time\n ${data.data?.date?.gregorian?.weekday?.en ?? ''}",
                            style: AppStyles.bold18Black,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),

                        Expanded(
                          child: AutoSizeText(
                            textAlign:TextAlign.center ,
                            data.data!.date!.readable!,
                            style: AppStyles.bold18Black,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: size.height * .005),
                    CarouselSlider.builder(
                      itemCount: time.length,
                      itemBuilder: (context, index, realIndex) {
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          padding: const EdgeInsets.all(10),
                          margin: const EdgeInsets.symmetric(horizontal: 5),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18),
                            gradient: const LinearGradient(
                              colors: [Colors.black, AppColor.primaryColor],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                          ),
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  time.keys.elementAt(index),
                                  style: AppStyles.bold22White,
                                ),
                                SizedBox(height: 6),
                                AutoSizeText(
                                  formatTimeTo12(
                                    time.values
                                        .elementAt(index)
                                        .substring(0, 5),
                                  ).replaceAll(" ", "\n"),
                                  textAlign: TextAlign.center,
                                  style: AppStyles.bold22White,
                                  maxLines: 2,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                      options: CarouselOptions(
                        scrollDirection: Axis.horizontal,
                        height: size.height * 0.2,
                        viewportFraction: 0.3,
                         enlargeCenterPage: true,
                        enlargeFactor: 0.4,
                        enableInfiniteScroll: true,
                        autoPlay: false,
                        scrollPhysics: const BouncingScrollPhysics(),
                        autoPlayCurve: Curves.easeInOut,
                      ),
                    ),
                 //   SizedBox(height: size.height * .005),

                  ],
                ),
              );
            },
          ),
          Expanded(
            child: FutureBuilder<List<String>>(
              future: AzkarModel.loadAzkarTypes(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                var types = snapshot.data!;
                return GridView.builder(
                  padding: const EdgeInsets.all(16),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 1.2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemCount: types.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                AzkarDetailScreen( azkarType: types[index],),
                          ),
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Colors.black, AppColor.primaryColor],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Center(
                          child: Text(
                            types[index],
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 25,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),

        ],
      ),
    );
  }

  String formatTimeTo12(String time24) {
    try {
      final date = DateFormat("HH:mm").parse(time24);
      return DateFormat("hh:mm a").format(date);
    } catch (e) {
      return time24;
    }
  }
}
