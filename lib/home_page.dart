import 'package:flutter/material.dart';
import 'package:practise_responsive_app/constants/ui_constants.dart';
import 'package:practise_responsive_app/utils/device_helper.dart';
import 'package:practise_responsive_app/widgets/app_button.dart';
import 'package:practise_responsive_app/widgets/app_text.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(child: LayoutBuilder(
          builder: (context, constraints) {
            return Column(
              spacing: UiConstants.spacingMedium(context),
              children: [
              BannerSection(
                deviceWidth: constraints.maxWidth,
              ),
              FeatureSection()

              ],
            );
          },
        ),
      ),
    )
    );
  }
}

/// banner
class BannerSection extends StatelessWidget {
  final double deviceWidth;
  const BannerSection({super.key, required this.deviceWidth});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/home_banner.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: Padding(
        padding: UiConstants.paddingLarge(context),
        child: Column(
          spacing: UiConstants.spacingMedium(context),
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppText(
              text: "Responsive Design", fontSize: 40,
             style: TextStyle(
              
            ),),

            Row(
              spacing:20,
              children: [
                AppButton(textBtn: "Get started", onPressed: () {}),
                AppButton(textBtn: "Learn more", onPressed: () {})

              ],
            )

          ],
        ),
      ),
    );
  }
}


// feature section
class FeatureSection extends StatelessWidget {
  const FeatureSection({super.key});

  @override
  Widget build(BuildContext context) {

     if(DeviceHelper.isMobile(context)){
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [

            FeatureCard(title: "Responsive Design", description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit.", icon: Icons.design_services),
             FeatureCard(title: "Responsive Design", description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit.", icon: Icons.design_services),
              FeatureCard(title: "Responsive Design", description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit.", icon: Icons.design_services),
      
          ],);
     }

     if(DeviceHelper.isTablet(context)){
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [

            FeatureCard(title: "Responsive Design", description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit.", icon: Icons.design_services),
             FeatureCard(title: "Responsive Design", description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit.", icon: Icons.design_services),
              FeatureCard(title: "Responsive Design", description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit.", icon: Icons.design_services),
      
          ],);
     }

     if(DeviceHelper.isDesktop(context)){
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [

            FeatureCard(title: "Responsive Design", description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.", icon: Icons.design_services),
             FeatureCard(title: "Responsive Design", description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.", icon: Icons.design_services),
              FeatureCard(title: "Responsive Design", description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.", icon: Icons.design_services),
      
          ],);
     }
     
     return const SizedBox.shrink();
  }

  
}

class FeatureCard extends StatelessWidget {
    final IconData icon;
    final String title;
    final String description;

    const FeatureCard({
      super.key,
      required this.title,
      required this.description,
      required this.icon,
    });

    @override
    Widget build(BuildContext context) {
      return Padding(
        padding: UiConstants.paddingSmall(context), 
        child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: UiConstants.spacingSmall(context),
        children: [

          Icon(icon,size:55, color: Theme.of(context).colorScheme.primary,),
          AppText(text: title, fontSize: 16, style: TextStyle(fontWeight: FontWeight.bold),),
          SizedBox(
            width: 250,
            child:AppText(text: description, fontSize: 14, textAlign: TextAlign.center) ,
          )
          
          

        ],
      ));
    }
  }