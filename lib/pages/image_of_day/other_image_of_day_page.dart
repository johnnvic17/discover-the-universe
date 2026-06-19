import 'package:discover_the_universe/models/apod.dart';
import 'package:discover_the_universe/repositories/apod_repository.dart';
import 'package:discover_the_universe/styles/app_text_style.dart';
import 'package:discover_the_universe/widgets/error_message_card.dart';
import 'package:flutter/material.dart';

class OtherImageOfDayPage extends StatefulWidget {
  const OtherImageOfDayPage({super.key});

  @override
  State<OtherImageOfDayPage> createState() => _OtherImageOfDayPageState();
}

class _OtherImageOfDayPageState extends State<OtherImageOfDayPage> {
  late Future<Apod> apodFuture;
  final apodRepository = ApodRepository();

  @override
  void initState() {
    super.initState();
    _loadOtherApod();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder(
        future: apodFuture,
        builder: (context, snapshot) {
          final data = snapshot.data;

          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(color: Colors.white),

                  SizedBox(height: 16),

                  Text('Searching other image...', style: AppTextStyles.body),
                ],
              ),
            );
          }

          if (snapshot.hasError) {
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ErrorMessageCard(
                    icon: 'image_of_day_icon',
                    title: 'Sorry. Connection Error...',
                    description: 'Please try again',
                  ),

                  SizedBox(height: 30),

                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _loadOtherApod();
                      });
                    },
                    child: Text('Refresh'),
                  ),
                ],
              ),
            );
          }

          if (!snapshot.hasData) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ErrorMessageCard(
                    icon: 'image_of_day_icon',
                    title: 'Image not found',
                    description: 'Try reload page',
                  ),

                  SizedBox(height: 30),

                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _loadOtherApod();
                      });
                    },
                    child: Text('Refresh'),
                  ),
                ],
              ),
            );
          }

          return SingleChildScrollView(
            child: Column(
              children: [
                Image.network(
                  data!.hdurl,
                  fit: BoxFit.cover,
                  filterQuality: FilterQuality.high,
                  loadingBuilder: (context, child, progress) {
                    if (progress == null) {
                      return child;
                    }

                    return SizedBox(
                      width: double.infinity,
                      height: 200,
                      child: Center(
                        child: CircularProgressIndicator(color: Colors.white),
                      ),
                    );
                  },
                ),

                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 16),

                      Text(data.title, style: AppTextStyles.title),

                      SizedBox(height: 12),

                      Text(data.date, style: AppTextStyles.body),

                      SizedBox(height: 30),

                      Text(
                        data.explanation,
                        style: AppTextStyles.body,
                        textAlign: TextAlign.justify,
                      ),

                      SizedBox(height: 30),

                      Text('Copyright', style: AppTextStyles.title),

                      SizedBox(height: 12),

                      Text(data.copyright, style: AppTextStyles.body),

                      SizedBox(height: 30),

                      InkWell(
                        onTap: () {
                          setState(() {
                            apodFuture = apodRepository.getOtherApod();
                          });
                        },
                        child: Container(
                          width: double.infinity,
                          height: 60,
                          decoration: BoxDecoration(
                            color: Color(0xFF406AAF),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Center(
                            child: Text('Refresh', style: AppTextStyles.title),
                          ),
                        ),
                      ),

                      SizedBox(height: 30),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _loadOtherApod() {
    apodFuture = apodRepository.getOtherApod();
  }
}
