import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../../theme/app_colors.dart';
import '../../providers/auth_provider.dart';
import '../widgets/auth_text_field.dart';
import '../widgets/primary_button.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundCream,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Join Terra Admin',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryGreen,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Manage your community with ease.\nCreate your administrative account to get\nstarted.',
                style: GoogleFonts.inter(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 32),
              
              const AuthTextField(
                label: 'Full Name',
                hintText: 'Enter your full name',
                prefixIcon: Icons.person_outline,
              ),
              const SizedBox(height: 20),
              
              const AuthTextField(
                label: 'Email Address',
                hintText: 'name@example.com',
                prefixIcon: Icons.email_outlined,
              ),
              const SizedBox(height: 20),
              
              const AuthTextField(
                label: 'Mosque Name',
                hintText: 'Official mosque title',
                prefixIcon: Icons.home_work_outlined,
                labelSuffix: 'COMPULSORY',
              ),
              const SizedBox(height: 20),
              
              Consumer<AuthProvider>(
                builder: (context, authProvider, _) {
                  return AuthTextField(
                    label: 'Password',
                    hintText: 'Min. 8 characters',
                    prefixIcon: Icons.lock_outline,
                    obscureText: !authProvider.isPasswordVisible,
                    suffixIcon: IconButton(
                      icon: Icon(
                        authProvider.isPasswordVisible 
                            ? Icons.visibility_off_outlined 
                            : Icons.visibility_outlined,
                        color: AppColors.textSecondary,
                      ),
                      onPressed: authProvider.togglePasswordVisibility,
                    ),
                  );
                },
              ),
              const SizedBox(height: 20),
              
              Consumer<AuthProvider>(
                builder: (context, authProvider, _) {
                  return AuthTextField(
                    label: 'Confirm Password',
                    hintText: 'Repeat your password',
                    prefixIcon: Icons.lock_outline,
                    obscureText: !authProvider.isConfirmPasswordVisible,
                    suffixIcon: IconButton(
                      icon: Icon(
                        authProvider.isConfirmPasswordVisible 
                            ? Icons.visibility_off_outlined 
                            : Icons.visibility_outlined,
                        color: AppColors.textSecondary,
                      ),
                      onPressed: authProvider.toggleConfirmPasswordVisibility,
                    ),
                  );
                },
              ),
              const SizedBox(height: 32),
              
              PrimaryButton(
                text: 'Create Account',
                onPressed: () {
                  // Handle create account
                },
              ),
              const SizedBox(height: 32),
              
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Already have an account? ',
                    style: GoogleFonts.inter(
                      color: AppColors.textSecondary,
                      fontSize: 14,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Text(
                      'Log In',
                      style: GoogleFonts.inter(
                        color: AppColors.primaryGreen,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              Center(
                child: Icon(Icons.eco_outlined, color: AppColors.textSecondary.withOpacity(0.5)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
