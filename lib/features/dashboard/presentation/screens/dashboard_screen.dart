import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../theme/app_colors.dart';
import '../widgets/active_hadith_card.dart';
import '../widgets/dashboard_action_buttons.dart';
import '../widgets/status_card.dart';
import '../widgets/todays_timings_card.dart';


class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundCream,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Row(
          children: [
            const Icon(Icons.settings_input_antenna, color: AppColors.primaryGreen, size: 24), // Closer to tower icon
            const SizedBox(width: 12),
            Text(
              'Terra Admin',
              style: GoogleFonts.playfairDisplay(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryGreen,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none, color: AppColors.textSecondary),
            onPressed: () {},
          ),
          Padding(
            padding: const EdgeInsets.only(right: 20, left: 8),
            child: CircleAvatar(
              radius: 16,
              backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=11'), // Dummy avatar
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              StatusCard(),
              SizedBox(height: 20),
              DashboardActionButtons(),
              SizedBox(height: 32),
              TodaysTimingsCard(),
              SizedBox(height: 24),
              ActiveHadithCard(),
              SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
