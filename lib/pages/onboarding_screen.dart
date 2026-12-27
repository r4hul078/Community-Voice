import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'login_screen.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 40),
              Text('Welcome to CommunityVoice', style: AppTextStyles.headline),
              SizedBox(height: 30),

              Row(
                children: [
                  Text(
                    '1',
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: AppColors.black,
                    ),
                  ),
                  SizedBox(width: 15),
                  Expanded(child: Text('Report problems')),
                ],
              ),
              SizedBox(height: 25),

              Row(
                children: [
                  Text(
                    '2',
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: AppColors.body,
                    ),
                  ),
                  SizedBox(width: 15),
                  Expanded(
                    child: Text(
                      'Tap "Me too" on problems you also face instead of posting again.',
                    ),
                  ),
                ],
              ),
              SizedBox(height: 25),

              Row(
                children: [
                  Text(
                    '3',
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: AppColors.body,
                    ),
                  ),
                  SizedBox(width: 15),
                  Expanded(child: Text('We uppdate the reports.')),
                ],
              ),
              SizedBox(height: 50),

              SizedBox(
                width: double.infinity,
                height: 45,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => LoginScreen()),
                    );
                  },
                  child: Text('Next'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
