import 'package:discover_the_universe/models/epic.dart';
import 'package:discover_the_universe/repositories/epic_repository.dart';
import 'package:discover_the_universe/styles/app_text_style.dart';
import 'package:discover_the_universe/utils/date_format_utils.dart';
import 'package:discover_the_universe/widgets/earth_coordenates_card.dart';
import 'package:discover_the_universe/widgets/epic_image.dart';
import 'package:discover_the_universe/widgets/error_message_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class EarthRealTimePage extends StatefulWidget {
  const EarthRealTimePage({super.key});

  @override
  State<EarthRealTimePage> createState() => _EarthRealTimePageState();
}

class _EarthRealTimePageState extends State<EarthRealTimePage> {
  late Future<List<Epic>> epicFuture;
  final _epicRepository = EpicRepository();

  int epicIndex = 0;
  double? lat = 0;
  double? lon = 0;

  @override
  void initState() {
    super.initState();
    _loadEpic();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder(
        future: epicFuture,
        builder: (context, snapshot) {
          final data = snapshot.data?[epicIndex];

          lat = data?.centroidCoordinates["lat"];
          lon = data?.centroidCoordinates["lon"];

          final epicDate = DateFormatUtils.epicDateFormatter(data?.date);

          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(color: Colors.white),

                  SizedBox(height: 30),

                  Text('Searching Earth\'s records', style: AppTextStyles.body),
                ],
              ),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ErrorMessageCard(
                    icon: 'earth_icon',
                    title: 'Sorry. Connection Error...',
                    description: 'Please try again',
                  ),

                  SizedBox(height: 30),

                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _loadEpic();
                      });
                    },
                    child: Text('Refresh'),
                  ),
                ],
              ),
            );
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ErrorMessageCard(
                    icon: 'earth_icon',
                    title: 'Registers not found',
                    description: 'Try reload page',
                  ),

                  SizedBox(height: 30),

                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _loadEpic();
                      });
                    },
                    child: Text('Refresh'),
                  ),
                ],
              ),
            );
          }

          return Center(
            child: Column(
              children: [
                SizedBox(height: 80),

                Text('Earth in Real-time', style: AppTextStyles.title),

                SizedBox(height: 12),

                Text(data!.date, style: AppTextStyles.body),

                SizedBox(height: 30),

                EpicImage(date: epicDate, image: data.image),

                SizedBox(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      children: [
                        Text(
                          data.caption,
                          style: AppTextStyles.title,
                          textAlign: TextAlign.center,
                        ),

                        SizedBox(height: 16),

                        EarthCoordenatesCard(lat: lat!, lon: lon!),

                        SizedBox(height: 30),

                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 8),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              InkWell(
                                onTap: () {
                                  if (epicIndex == 0) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'You are in the first register.',
                                          style: AppTextStyles.body,
                                        ),
                                        backgroundColor: Colors.indigo,
                                      ),
                                    );
                                    return;
                                  }

                                  setState(() {
                                    epicIndex--;
                                  });
                                },
                                child: SizedBox(
                                  child: Column(
                                    children: [
                                      SvgPicture.asset(
                                        'assets/images/earth_previous.svg',
                                        width: 40,
                                        height: 40,
                                        color: Colors.white,
                                      ),

                                      SizedBox(height: 12),

                                      Text(
                                        'Previous',
                                        style: AppTextStyles.body,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              InkWell(
                                onTap: () {
                                  if (epicIndex == snapshot.data!.length - 1) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'You are in the last register.',
                                          style: AppTextStyles.body,
                                        ),
                                        backgroundColor: Colors.indigo,
                                      ),
                                    );
                                    return;
                                  }

                                  setState(() {
                                    epicIndex++;
                                  });
                                },
                                child: SizedBox(
                                  child: Column(
                                    children: [
                                      SvgPicture.asset(
                                        'assets/images/earth_next.svg',
                                        width: 40,
                                        height: 40,
                                        color: Colors.white,
                                      ),

                                      SizedBox(height: 12),

                                      Text('Next', style: AppTextStyles.body),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _loadEpic() {
    epicFuture = _epicRepository.findEpic();
  }
}
