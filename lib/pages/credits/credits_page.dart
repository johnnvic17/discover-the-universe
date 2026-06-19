import 'package:discover_the_universe/constants/credits_icons_items.dart';
import 'package:discover_the_universe/constants/credits_images_items.dart';
import 'package:discover_the_universe/models/credits/credits_icons.dart';
import 'package:discover_the_universe/models/credits/credits_image.dart';
import 'package:discover_the_universe/styles/app_text_style.dart';
import 'package:discover_the_universe/widgets/credits_icon_card.dart';
import 'package:discover_the_universe/widgets/credits_image_card.dart';
import 'package:flutter/material.dart';

class CreditsPage extends StatelessWidget {
  const CreditsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 80),
        
              Text('Data Sources', style: AppTextStyles.title),
        
              SizedBox(height: 12),
        
              Text('Data provided by NASA Open APIs.', style: AppTextStyles.body),
        
              SizedBox(height: 12),
        
              Text(
                'This application uses data from APOD (Astronomy Picture of the Day), EPIC (Earth Polychromatic Imaging Camera) and NASA Image and Video Library.',
                style: AppTextStyles.body,
                textAlign: TextAlign.justify,
              ),
        
              SizedBox(height: 16),
        
              Text(
                'This project is not affiliated with or endorsed by NASA.',
                style: AppTextStyles.body,
              ),
        
              SizedBox(height: 80),
        
              Text('Images', style: AppTextStyles.title),
        
              SizedBox(height: 16),
        
              SizedBox(
                height: 250,
                child: ListView.separated(
                  itemCount: creditsImageItems.length,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    final items = creditsImageItems;
        
                    return CreditsImageCard(
                      credits: CreditsImage(
                        image: items[index].image,
                        author: items[index].author,
                        font: items[index].font,
                      ),
                    );
                  },
                  separatorBuilder: (context, index) {
                    return SizedBox(width: 16,);
                  },
                ),
              ),
        
              SizedBox(height: 40,),
        
              Text('Icons', style: AppTextStyles.title),
        
              SizedBox(height: 16),
        
              SizedBox(
                height: 220,
                child: ListView.builder(
                  itemCount: creditsIconItems.length,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    final items = creditsIconItems;
        
                    return CreditsIconCard(
                      credits: CreditsIcons(
                        icon: items[index].icon,
                        author: items[index].author,
                        license: items[index].license,
                        font: items[index].font,
                      ),
                    );
                  },
                ),
              ),
        
              SizedBox(height: 60,),
        
              Text('About the project', style: AppTextStyles.title),
        
              SizedBox(height: 12,),
        
              Text(
                'Discover the Universe is a portfolio project designed to put my Flutter skills into practice and transform ideas into real applications.',
                style: AppTextStyles.body,
                textAlign: TextAlign.justify,
              ),
        
              SizedBox(height: 20,),
        
              Center(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text('Version 1.0.0', style: AppTextStyles.title,),
                        
                    SizedBox(height: 12,),
                        
                    Text('Developed by João Victor', style: AppTextStyles.body,),

                    SizedBox(height: 12,),


                    Text('Github: johnnvic17', style: AppTextStyles.body,),
                        
                    SizedBox(height: 32,)
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
