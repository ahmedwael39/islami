import 'dart:async';
import 'dart:convert';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:islami/api/api_manager.dart';
import 'package:islami/models/time_model/time_model.dart';
import 'package:islami/tabs/time/azkar_details_screen.dart';
import 'package:islami/tabs/time/salah.dart';


class TimeTab extends StatefulWidget {
  const TimeTab({super.key});

  @override
  State<TimeTab> createState() => _TimeTabState();
}

class _TimeTabState extends State<TimeTab> with SingleTickerProviderStateMixin {
  List<String> azkar = [];
  Timer? countdownTimer;
  late AnimationController _pulseController;
  final ValueNotifier<Duration> timeRemainingNotifier =
      ValueNotifier(Duration.zero);

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
      lowerBound: 0.8,
      upperBound: 1.2,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    countdownTimer?.cancel();
    _pulseController.dispose();
    timeRemainingNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(5.0),
        child: Column(
          children: [
            FutureBuilder<TimeModel>(
              future: ApiManager.getTime(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                } else if (!snapshot.hasData || snapshot.data == null) {
                  return const Center(child: Text('No data'));
                }

                final time = snapshot.data!;
                final timings = time.data!.timings!;
                final date = time.data!.date!;
                final gregorian = date.gregorian!;
                final hijri = date.hijri!;

                final prayerNames = [
                  "Fajr",
                  "Dhuhr",
                  "Asr",
                  "Maghrib",
                  "Isha"
                ];
                final prayerTimes = [
                  timings.fajr,
                  timings.dhuhr,
                  timings.asr,
                  timings.maghrib,
                  timings.isha,
                ];

                final now = DateTime.now();
                DateTime? nextPrayerTime;
                String nextPrayerName = '';

                for (int i = 0; i < prayerNames.length; i++) {
                  final timeString = prayerTimes[i];
                  if (timeString == null) continue;

                  final parts = timeString.split(':');
                  if (parts.length < 2) continue;

                  final cleanHour =
                      parts[0].replaceAll(RegExp(r'\D'), '');
                  final cleanMinute =
                      parts[1].replaceAll(RegExp(r'\D'), '');

                  final prayerTime = DateTime(
                    now.year,
                    now.month,
                    now.day,
                    int.tryParse(cleanHour) ?? 0,
                    int.tryParse(cleanMinute) ?? 0,
                  );

                  if (prayerTime.isAfter(now)) {
                    nextPrayerTime = prayerTime;
                    nextPrayerName = prayerNames[i];
                    break;
                  }
                }

                if (nextPrayerTime == null && prayerTimes[0] != null) {
                  final firstParts = prayerTimes[0]!.split(':');
                  final cleanHour =
                      firstParts[0].replaceAll(RegExp(r'\D'), '');
                  final cleanMinute =
                      firstParts[1].replaceAll(RegExp(r'\D'), '');
                  nextPrayerTime = DateTime(
                    now.year,
                    now.month,
                    now.day + 1,
                    int.tryParse(cleanHour) ?? 0,
                    int.tryParse(cleanMinute) ?? 0,
                  );
                  nextPrayerName = prayerNames[0];
                }

                if (nextPrayerTime != null) {
                  timeRemainingNotifier.value =
                      nextPrayerTime.difference(now);
                  countdownTimer?.cancel();
                  countdownTimer =
                      Timer.periodic(const Duration(seconds: 1), (_) {
                    final diff =
                        nextPrayerTime!.difference(DateTime.now());
                    if (!diff.isNegative) {
                      timeRemainingNotifier.value = diff;
                    } else {
                      countdownTimer?.cancel();
                    }
                  });
                }

                final formattedNextPrayerTime = nextPrayerTime != null
                    ? DateFormat('h:mm a').format(nextPrayerTime)
                    : "--:--";

                return Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF856B3F),
                    borderRadius: BorderRadius.circular(40),
                  ),
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: Image.asset(
                          'assets/images/Group 35 (1).png',
                          fit: BoxFit.cover,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 5.0),
                        child: Column(
                          children: [
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  children: [
                                    Padding(
                                      padding:
                                          const EdgeInsets.symmetric(
                                              horizontal: 9.0),
                                      child: Text(
                                        '${gregorian.day ?? ''}\n${gregorian.month?.en ?? ''},\n${gregorian.year ?? ''}',
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                Column(
                                  children: [
                                    const Text(
                                      'Pray Time',
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                      ),
                                    ),
                                    Text(
                                      gregorian.weekday?.en ?? '',
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ],
                                ),
                                Text(
                                  '${hijri.day} \n${hijri.month?.en ?? ''},\n${hijri.year}',
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                            CarouselSlider.builder(
                              itemCount: prayerNames.length,
                              itemBuilder:
                                  (context, index, realIdx) {
                                final rawTime =
                                    prayerTimes[index] ?? '--:--';
                                final formattedTime =
                                    _format12Hour(rawTime);
                                return Salah(
                                  salaname: prayerNames[index],
                                  salatime: formattedTime,
                                );
                              },
                              options: CarouselOptions(
                                height: size.height * 0.17,
                                viewportFraction: 0.35,
                                enlargeCenterPage: true,
                                enlargeFactor: 0.2,
                              ),
                            ),
                            Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.center,
                                  children: [
                                    const Text(
                                      'Next Prayer - ',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 18,
                                      ),
                                    ),
                                    Text(
                                      '$nextPrayerName ($formattedNextPrayerTime)',
                                      style: const TextStyle(
                                        color: Colors.black,
                                        fontSize: 22,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                                ScaleTransition(
                                  scale: _pulseController,
                                  child:
                                      ValueListenableBuilder<
                                          Duration>(
                                    valueListenable:
                                        timeRemainingNotifier,
                                    builder:
                                        (context, value, _) {
                                      final formatted =
                                          _formatDuration(value);
                                      return Text(
                                        formatted,
                                        style:
                                            const TextStyle(
                                          fontSize: 30,
                                          fontWeight:
                                              FontWeight.bold,
                                          color: Colors.black,
                                          letterSpacing: 1.5,
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: 10),
            Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: 15.0,
                      vertical: 10),
                  child: Text(
                    'Azkar',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                buildAzkarGrid(),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _format12Hour(String time24) {
    try {
      final parts = time24.split(':');
      if (parts.length < 2) return time24;
      final hour =
          int.tryParse(parts[0]) ?? 0;
      final minute = int.tryParse(
              parts[1].replaceAll(RegExp(r'\D'), '')) ??
          0;
      final dt =
          DateTime(2025, 1, 1, hour, minute);
      return DateFormat('h:mm a')
          .format(dt);
    } catch (_) {
      return time24;
    }
  }

  String _formatDuration(Duration duration) {
    final hours = duration.inHours
        .remainder(24)
        .toString()
        .padLeft(2, '0');
    final minutes = duration.inMinutes
        .remainder(60)
        .toString()
        .padLeft(2, '0');
    final seconds = duration.inSeconds
        .remainder(60)
        .toString()
        .padLeft(2, '0');
    return "$hours:$minutes:$seconds";
  }

  Widget buildAzkarGrid() {
    final List<Map<String, String>>
        azkarItems = [
      {
        'image':
            'assets/images/Group 15 (1).png',
        'title': 'Morning Azkar',
        'key': 'أذكار الصباح',
      },
      {
        'image':
            'assets/images/Group 16 (1).png',
        'title': 'Evening Azkar',
        'key': 'أذكار المساء',
      },
      {
        'image':
            'assets/images/Group 17 (1).png',
        'title': 'Waking Azkar',
        'key': 'أذكار الاستيقاظ',
      },
      {
        'image':
            'assets/images/Group 18 (1).png',
        'title': 'Sleeping Azkar',
        'key': 'أذكار النوم',
      },
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics:
          const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(7),
      itemCount: azkarItems.length,
      gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1,
      ),
      itemBuilder: (context, index) {
        final item = azkarItems[index];
        return GestureDetector(
          onTap: () async {
            final text =
                await rootBundle.loadString(
                    'assets/azkar/azkar.json');
            final data =
                json.decode(text);
            final raw =
                data[item['key']];

            List<dynamic> tempList = [];

            if (raw is List) {
              for (var element in raw) {
                if (element is List) {
                  tempList
                      .addAll(element);
                } else {
                  tempList
                      .add(element);
                }
              }
            }

            List<Map<String, String>>
                azkarList =
                tempList.map((e) {
              if (e is Map) {
                return {
                  'content': e[
                              'content']
                          ?.toString() ??
                      '',
                  'count': e[
                              'count']
                          ?.toString() ??
                      '1',
                };
              }
              return {
                'content':
                    e.toString(),
                'count': '1'
              };
            }).toList();

            Navigator.push(
              // ignore: use_build_context_synchronously
              context,
              MaterialPageRoute(
                builder: (_) =>
                    AzkarDetailsScreen(
                  title:
                      item['title']!,
                  azkarList:
                      azkarList,
                ),
              ),
            );
          },
          child: Container(
            decoration: BoxDecoration(
              borderRadius:
                  BorderRadius.circular(
                      12),
            ),
            child: Stack(
              alignment:
                  Alignment.bottomCenter,
              children: [
                Image.asset(
                  item['image']!,
                  height: 259,
                  width:
                      double.infinity,
                  fit: BoxFit.fill,
                ),
                Padding(
                  padding:
                      const EdgeInsets
                          .all(8.0),
                  child: Text(
                    item['title']!,
                    style:
                        const TextStyle(
                      color:
                          Colors.white,
                      fontSize: 16,
                      fontWeight:
                          FontWeight
                              .bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> getAzkarmorning() async =>
      _loadAzkar("أذكار الصباح");
  Future<void> getAzkarnight() async =>
      _loadAzkar("أذكار المساء");
  Future<void> getAzkarsleep() async =>
      _loadAzkar("أذكار النوم");
  Future<void> getAzkarwalkup() async =>
      _loadAzkar("أذكار الاستيقاظ");

  Future<void> _loadAzkar(
      String key) async {
    final text =
        await rootBundle.loadString(
            'assets/azkar/azkar.json');
    final data = json.decode(text);
    final raw = data[key];
    azkar = raw is List
        ? raw
            .map((e) =>
                e.toString())
            .toList()
        : [];
    setState(() {});
  }
}
